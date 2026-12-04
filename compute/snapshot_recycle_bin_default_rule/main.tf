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


# [START compute_snapshot_recycle_bin_set_default_rule ]

resource "google_compute_snapshot_recycle_bin_policy" "default" {

  provider = google-beta
  project  = "my-project1"

  # Set a default 1-day retention rule for all snapshots in my-project1.
  rules {
    name = "default"
    standard_snapshots {
      retention_duration_days = 1
    }
  }
}

# [END compute_snapshot_recycle_bin_set_default_rule ]


