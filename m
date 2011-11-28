Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RV2Ba-0004ow-SF
	for mharc-grub-devel@gnu.org; Mon, 28 Nov 2011 09:27:58 -0500
Received: from eggs.gnu.org ([140.186.70.92]:57190)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mads@kiilerich.com>) id 1RV2BT-0004op-Tw
	for grub-devel@gnu.org; Mon, 28 Nov 2011 09:27:57 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mads@kiilerich.com>) id 1RV2BO-0000f0-45
	for grub-devel@gnu.org; Mon, 28 Nov 2011 09:27:51 -0500
Received: from mail-fx0-f41.google.com ([209.85.161.41]:49854)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mads@kiilerich.com>) id 1RV2BN-0000eh-PK
	for grub-devel@gnu.org; Mon, 28 Nov 2011 09:27:45 -0500
Received: by faaa26 with SMTP id a26so220974faa.0
	for <grub-devel@gnu.org>; Mon, 28 Nov 2011 06:27:44 -0800 (PST)
Received: by 10.152.104.20 with SMTP id ga20mr28793096lab.13.1322490462090;
	Mon, 28 Nov 2011 06:27:42 -0800 (PST)
Received: from [192.168.42.117] (cpe.ge-0-1-0-393.taanqu1.customer.tele.dk.
	[80.160.92.2]) by mx.google.com with ESMTPS id
	hr17sm31807808lab.12.2011.11.28.06.27.38
	(version=TLSv1/SSLv3 cipher=OTHER);
	Mon, 28 Nov 2011 06:27:39 -0800 (PST)
Message-ID: <4ED39A59.20503@kiilerich.com>
Date: Mon, 28 Nov 2011 15:27:37 +0100
From: Mads Kiilerich <mads@kiilerich.com>
User-Agent: Mozilla/5.0 (X11; Linux i686;
	rv:8.0) Gecko/20111115 Thunderbird/8.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH, RFC, RFT] Mactel integration
References: <4ED38BC0.6090100@gmail.com>
In-Reply-To: <4ED38BC0.6090100@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.161.41
Cc: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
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
X-List-Received-Date: Mon, 28 Nov 2011 14:27:57 -0000

On 11/28/2011 02:25 PM, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> Hello all. Based on the information from
> http://mjg59.dreamwidth.org/7468.html I intend to add support for such
> install. It requires a small HFS+ volume mounted at /boot/mactel. I also
> simplify handling of EFI directories by adding explicit option to
> specify it and removing some "compatibility" kludges (they don't make
> anything compatible with anything since "old behaviour" was mostly not
> to install at all) which made the code in question difficult to
> maintain.

Matthew will perhaps give a more thorough response, but I would like to 
add a few quick comments.

Matthew also created http://www.codon.org.uk/~mjg59/mactel-boot/ , so 
there seems to be some duplicate work there.

His approach is discussed further on 
https://bugzilla.redhat.com/show_bug.cgi?id=755093 .

A quick summary is that it (in my opinion) is a bit unclear what Macs 
_really_ needs. There are several ways grub can be used to boot Macs, 
and it is not completely clear whether HFS blessing or HFS is necessary 
at all. The Mac boot loader detects FAT partitions and will by default 
also boot from /EFI/BOOT - also on the system partition. The OS/X 
"Startup Drive" configuration is a bit more sensitive, but it seems like 
what it writes to PRAM/VRAM is more important than the HFS blessing.

/Mads

