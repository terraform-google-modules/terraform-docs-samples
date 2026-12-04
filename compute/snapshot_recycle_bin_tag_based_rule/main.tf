/**
 * Copyright 2026 Google LLC
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *      http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

# [START compute_snapshot_recycle_bin_set_tag_based_rule]

resource "google_compute_snapshot_recycle_bin_policy" "tag_policy" {
  provider = google-beta
  project  = "my-project1"

  # This rule keeps snapshots with the project-level tag "tf-tag-test/keep"
  # for 7 days after deletion.

  rules {
    name = "my-project1/tf-tag-test/keep"
    standard_snapshots {
      retention_duration_days = 7
    }
  }

  # This rule immediately erases snapshots with the tag "tf-tag-test/dontkeep"
  # upon deletion.
  rules {
    name = "my-project1/tf-tag-test/dontkeep"
    standard_snapshots {
      retention_duration_days = 0
    }
  }
}

# [END compute_snapshot_recycle_bin_set_tag_based_rule]

