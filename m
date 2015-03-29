Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YcCYz-0006tn-D3
	for mharc-grub-devel@gnu.org; Sun, 29 Mar 2015 08:43:37 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36851)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zen25000@zen.co.uk>) id 1YcCYw-0006tF-ST
	for grub-devel@gnu.org; Sun, 29 Mar 2015 08:43:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <zen25000@zen.co.uk>) id 1YcCYr-00010t-IV
	for grub-devel@gnu.org; Sun, 29 Mar 2015 08:43:34 -0400
Received: from rgout0404.bt.lon5.cpcloud.co.uk ([65.20.0.217]:51460)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zen25000@zen.co.uk>) id 1YcCYr-00010n-AV
	for grub-devel@gnu.org; Sun, 29 Mar 2015 08:43:29 -0400
X-OWM-Source-IP: 81.134.108.164(GB)
X-OWM-Env-Sender: ashton.models@btinternet.com
X-CTCH-RefID: str=0001.0A090202.5517EBD9.0067, ss=1, re=0.001, recu=0.000,
	reip=0.000, cl=1, cld=1, fgs=0
X-Junkmail-Premium-Raw: score=7/50, refid=2.7.2:2015.3.29.101819:17:7.944,
	ip=81.134.108.164, rules=__MOZILLA_MSGID, 
	__HAS_MSGID, __SANE_MSGID, __HAS_FROM, __HAS_REPLYTO, __USER_AGENT,
	__MOZILLA_USER_AGENT, __MIME_VERSION, __TO_MALFORMED_2, __TO_NO_NAME,
	__SUBJ_ALPHA_START, __CT, __CT_TEXT_PLAIN, __CTE,
	__REPLYTO_SAMEAS_FROM_ADDY, 
	__REPLYTO_SAMEAS_FROM_ACC, __REPLYTO_SAMEAS_FROM_DOMAIN,
	BODYTEXTP_SIZE_3000_LESS, BODY_SIZE_400_499, __MIME_TEXT_ONLY,
	RDNS_GENERIC_POOLED, HTML_00_01, HTML_00_10, BODY_SIZE_5000_LESS,
	RDNS_SUSP_GENERIC, BODY_SIZE_1000_LESS, RDNS_SUSP, BODY_SIZE_2000_LESS, 
	BODY_SIZE_7000_LESS, NO_URI_FOUND
X-CTCH-Spam: Unknown
Received: from [192.168.1.65] (81.134.108.164) by
	rgout04.bt.lon5.cpcloud.co.uk (8.6.122.06) (authenticated as
	ashton.models@btinternet.com)
	id 5516AD1800186F1F for grub-devel@gnu.org;
	Sun, 29 Mar 2015 13:10:50 +0100
Message-ID: <5517EBD8.8070901@zen.co.uk>
Date: Sun, 29 Mar 2015 13:11:04 +0100
From: Barry Jackson <zen25000@zen.co.uk>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:31.0) Gecko/20100101 Thunderbird/31.5.0
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: grub-lnstall option (UEFI) for chainloading
Content-Type: text/plain; charset=windows-1252; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Windows NT kernel [generic]
	[fuzzy]
X-Received-From: 65.20.0.217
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
X-List-Received-Date: Sun, 29 Mar 2015 12:43:35 -0000

Hello,
Currently when installing grub2 on UEFI, the running system's grub2 
writes an entry to the ESP making it the controlling grub.

Can an option to grub2-install be added that installs only to 
/boot/grub2 and creates core.efi, but does *not* write into the ESP?

This would provide similar functionality to the --no-bootsector option 
used in PC-BIOS systems for using a Master grub partition that 
chainloads into multiple operating systems.

