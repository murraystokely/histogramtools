% Copyright 2013 Google Inc. All Rights Reserved.
%
% Licensed under the Apache License, Version 2.0 (the "License");
% you may not use this file except in compliance with the License.
% You may obtain a copy of the License at
%
%     http://www.apache.org/licenses/LICENSE-2.0
%
% Unless required by applicable law or agreed to in writing, software
% distributed under the License is distributed on an "AS IS" BASIS,
% WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
% See the License for the specific language governing permissions and
% limitations under the License.
%
% Author: mstokely@google.com (Murray Stokely)

\name{IntersectHistograms}
\alias{IntersectHistograms}
\title{Intersect Histograms}
\description{
Takes two histograms with identical bucket boundaries and returns a
histogram of the intersection of the two.  Each bucket of the returned
histogram contains the minimum of the equivalent buckets in the two
provided histograms.
}
\usage{
IntersectHistograms(h1, h2)
}
\arguments{
  \item{h1,h2}{\code{"histogram"} objects (created by
    \code{\link[graphics]{hist}}) representing a dataset summarized by binning.}
}
\value{
  An object of class \code{"histogram"} whose \code{breaks} match those
  of the input histograms and whose \code{counts} are the elementwise
  minimum of the counts in \code{h1} and \code{h2}.  The result is
  count-only, even for polynomial histograms, since the intersection of
  two buckets has no defined moments.
}
\references{
Swain, Michael J., and Dana H. Ballard. "Color indexing." International journal of computer vision 7.1 (1991): 11-32.
}
\author{Murray Stokely \email{murray@stokely.org}}
\seealso{
\code{\link{HistogramTools-package}},
\code{\link[graphics]{hist}}.
}
\examples{
h1 <- hist(runif(100), plot=FALSE)
h2 <- hist(runif(100), plot=FALSE)
plot(IntersectHistograms(h1, h2))
}
