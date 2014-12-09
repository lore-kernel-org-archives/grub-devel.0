Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XyKWk-0006FU-6B
	for mharc-grub-devel@gnu.org; Tue, 09 Dec 2014 08:08:30 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:32874)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zen25000@zen.co.uk>) id 1XyKWc-0006DF-4r
	for grub-devel@gnu.org; Tue, 09 Dec 2014 08:08:28 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <zen25000@zen.co.uk>) id 1XyKWQ-0002XK-0x
	for grub-devel@gnu.org; Tue, 09 Dec 2014 08:08:22 -0500
Received: from rgout0503.bt.lon5.cpcloud.co.uk ([65.20.0.224]:32352)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zen25000@zen.co.uk>) id 1XyKWP-0002SF-P1
	for grub-devel@gnu.org; Tue, 09 Dec 2014 08:08:09 -0500
X-CTCH-RefID: str=0001.0A090203.5486EC8C.0024, ss=1, re=0.001, recu=0.000,
	reip=0.000, cl=1, cld=1, fgs=0
X-Junkmail-Premium-Raw: score=27/50, refid=2.7.2:2014.12.7.185119:17:27.888,
	ip=86.179.2.29, rules=__MOZILLA_MSGID, 
	__HAS_MSGID, __SANE_MSGID, __HAS_FROM, __HAS_REPLYTO, __USER_AGENT,
	__MOZILLA_USER_AGENT, __MIME_VERSION, __TO_MALFORMED_2, __TO_NO_NAME,
	__CT, 
	__CT_TEXT_PLAIN, __CTE, __REPLYTO_SAMEAS_FROM_ADDY,
	__REPLYTO_SAMEAS_FROM_ACC, __REPLYTO_SAMEAS_FROM_DOMAIN, __ANY_URI,
	__URI_NO_MAILTO, __URI_NO_WWW, __URI_NO_PATH, __SUBJ_ALPHA_NEGATE,
	BODYTEXTP_SIZE_3000_LESS, BODY_SIZE_500_599, __MIME_TEXT_ONLY,
	RDNS_GENERIC_POOLED, __URI_NS, SXL_IP_DYNAMIC[29.2.179.86.fur],
	HTML_00_01, 
	HTML_00_10, BODY_SIZE_5000_LESS, RDNS_SUSP_GENERIC, BODY_SIZE_1000_LESS,
	RDNS_SUSP, BODY_SIZE_2000_LESS, BODY_SIZE_7000_LESS
X-CTCH-Spam: Unknown
Received: from [192.168.1.65] (86.179.2.29) by rgout05.bt.lon5.cpcloud.co.uk
	(8.6.122.06) (authenticated as ashton.models@btinternet.com)
	id 54842BDC00461A44 for grub-devel@gnu.org;
	Tue, 9 Dec 2014 12:35:23 +0000
Message-ID: <5486EC88.1010908@zen.co.uk>
Date: Tue, 09 Dec 2014 12:35:20 +0000
From: Barry Jackson <zen25000@zen.co.uk>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:31.0) Gecko/20100101 Thunderbird/31.3.0
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Query about GRUB_ENABLE_CRYPTODISK
Content-Type: text/plain; charset=windows-1252; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Windows NT kernel [generic]
	[fuzzy]
X-Received-From: 65.20.0.224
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
X-List-Received-Date: Tue, 09 Dec 2014 13:08:28 -0000

Hello,
In Mageia it has been proposed that GRUB_ENABLE_CRYPTODISK=y be made the 
default setting in /etc/default/grub for all installations, whether they 
use encryption or not.
The bug report is here:

https://bugs.mageia.org/show_bug.cgi?id=14741

I already had a useful reply on IRC from Jordan (copied in report) who 
suggested asking here as well in case this raises other issues.

This is fairly urgent as we are in version freeze for the next release 
of the distro.

Any comments would be appreciated.

Barry

