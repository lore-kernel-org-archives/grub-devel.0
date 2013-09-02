Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VGYmI-00047k-Vg
	for mharc-grub-devel@gnu.org; Mon, 02 Sep 2013 14:23:06 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36612)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ayanes@gnu.org>) id 1VGYmF-00046J-P3
	for grub-devel@gnu.org; Mon, 02 Sep 2013 14:23:05 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <ayanes@gnu.org>) id 1VGYmE-0002gH-SL
	for grub-devel@gnu.org; Mon, 02 Sep 2013 14:23:03 -0400
Received: from fencepost.gnu.org ([2001:4830:134:3::e]:38441)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ayanes@gnu.org>) id 1VGYmE-0002fw-He
	for grub-devel@gnu.org; Mon, 02 Sep 2013 14:23:02 -0400
Received: from ayanes by fencepost.gnu.org with local (Exim 4.71)
	(envelope-from <ayanes@gnu.org>) id 1VGYmE-0005M0-7L
	for grub-devel@gnu.org; Mon, 02 Sep 2013 14:23:02 -0400
Date: Mon, 2 Sep 2013 14:23:02 -0400
From: Adrian Yanes <ayanes@gnu.org>
To: grub-devel@gnu.org
Subject: [PATCH] GRUB manual link to source results in 404
Message-ID: <20130902182301.GA19323@gnu.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="LQksG6bCIzRHxTLp"
Content-Disposition: inline
User-Agent: Mutt/1.5.20 (2009-06-14)
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2001:4830:134:3::e
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 02 Sep 2013 18:23:05 -0000


--LQksG6bCIzRHxTLp
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Closes https://savannah.gnu.org/bugs/?39714

--LQksG6bCIzRHxTLp
Content-Type: text/x-diff; charset=us-ascii
Content-Disposition: attachment; filename="FixDoc#39714.patch"

# Bazaar merge directive format 2 (Bazaar 0.90)
# revision_id: ayanes@gnu.org-20130902180649-q3k19yzi6mb8bf3q
# target_branch: http://bzr.savannah.gnu.org/r/grub/trunk/grub/
# testament_sha1: a72bfe91c298879b8c289c7b03d152464fb30da4
# timestamp: 2013-09-02 11:08:00 -0700
# base_revision_id: phcoder@gmail.com-20130823070111-345f103byvfnunt2
# 
# Begin patch
=== modified file 'docs/grub.texi'
--- docs/grub.texi	2013-08-08 08:55:24 +0000
+++ docs/grub.texi	2013-09-02 18:06:49 +0000
@@ -5630,7 +5630,7 @@
 @end example
 
 Also, the latest version is available using Bazaar. See
-@uref{http://www.gnu.org/software/grub/grub-download.en.html} for more
+@uref{http://www.gnu.org/software/grub/grub-download.html} for more
 information.
 
 @node Reporting bugs

# Begin bundle
IyBCYXphYXIgcmV2aXNpb24gYnVuZGxlIHY0CiMKQlpoOTFBWSZTWR/OIyAAAXnfgAAwWHP/93MA
ACC/7//6UANdPdAZ6xoAySNSbBNTwym0I0TyjymZQHqNAQqNimE002QgxGEwAE0yYDKp6nk2qPKP
UANNNA9IBoAAETRAmCYj0aJkMCYjEYTRgkiTET0mTEyTJ5Un4qek9qahtQaNNqHcQFF2AQwcuZCu
cGQABMBTlQZX4s7UkICOHomKSkfUomB5IGba2f3r+aazIhDap75a1+JUhFwpupgH1qfgF5xnPvJV
ZYfmkHuoVqezu8ARuQDi3dFwW5rzOsogBYmBal5wXARIThBtReSdM7JouLkq1FP9j0HhdwW8UF2b
yHApReB32kKB5gBC90up2OQkAQWXbQgU2jZrnuMAoO/+gnKUlnhutu916sIary4itoslKb9DQsWF
GsDzieij5sRWKYR0nOxy1SWl5WOc5t9bZZefFbCrE+dDbezpmsMB44p7c5YixWylq2ZQu6XwupBt
FVuvXMgo2PVdSjUUhcoEjAK6OrCDER6715ir3KjLhwKrbVaZF+akVpWGEXWqobSqm9HZ7eForrjc
nMBbt2ToK1dHSW6BZR03LeKrLZ5W3XzeBDfF2ycqdRTyaJMJxY5fqbc7Pz0INt17dl3S+9O9jsmP
s9xbdBFfh4NCgLBX+273rPaJfGqSkDqVXTJMi+3QnyzlIhNo4BLNcdIEITKhMRCDe+F7MAYXLPgB
ANox5oK4YXVc9ylHzMIDLJCdi02iAcWm0phVoEkUc8zBU1FPp7dNAqJY4C4Ol7787haMuWTEyVLG
BxilTlbHKldFucjEz1UNg0KHfQ1136/jeBt0K7AZJ/C9dNYr58tBcpQkaWntz9NFg6tx7v5cQNkf
dB4b9vDMxPquPY2Dx8lLd8cVguGp2FDG1jO34TT7ma1UCHl/QXfjXKGYemwN8Q9sv4E2CxCfZYgE
ARQF5zCp/TBEpXiaTjLAa11xbVlTtKtoapgC3gEHAfL3x4JgqZXAaqCbhdqcljo4TD5VFeQV9QIL
2XeKlk9tc4cc2ZVEnVeL6owWYvoob1Xyx0FAPZqqMimt5ECePygsXw+lSk2nRJ1A5jJV9Kob1nTE
Gmb28TJgzYfkDN8y1p3oxOeCr4cqH1oFqajxZYR1qqAZLCEFPPdBdViFvXffOHG/zrSv90xil6xX
uKEy4VeOf/i7kinChID+cRkA

--LQksG6bCIzRHxTLp--

