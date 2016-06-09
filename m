Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bB75s-000439-FS
	for mharc-grub-devel@gnu.org; Thu, 09 Jun 2016 17:02:24 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58948)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <amc96@hermes.cam.ac.uk>) id 1bB75q-00041h-Tz
	for grub-devel@gnu.org; Thu, 09 Jun 2016 17:02:23 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <amc96@hermes.cam.ac.uk>) id 1bB75l-0001BA-S7
	for grub-devel@gnu.org; Thu, 09 Jun 2016 17:02:21 -0400
Received: from ppsw-33.csi.cam.ac.uk ([131.111.8.133]:57770)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <amc96@hermes.cam.ac.uk>) id 1bB75l-0001Av-M7
	for grub-devel@gnu.org; Thu, 09 Jun 2016 17:02:17 -0400
X-Cam-AntiVirus: no malware found
X-Cam-ScannerInfo: http://www.cam.ac.uk/cs/email/scanner/
Received: from host-92-20-240-11.as13285.net ([92.20.240.11]:49889
	helo=[192.168.1.6])
	by ppsw-33.csi.cam.ac.uk (smtp.hermes.cam.ac.uk [131.111.8.157]:587)
	with esmtpsa (PLAIN:amc96) (TLSv1.2:ECDHE-RSA-AES128-GCM-SHA256:128)
	id 1bB75i-000rnE-gS (Exim 4.86_36-e07b163)
	(return-path <amc96@hermes.cam.ac.uk>); Thu, 09 Jun 2016 22:02:14 +0100
Subject: Re: [MULTIBOOT2 DOC PATCH 01/10] multiboot2: Remove redundant if
To: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org,
	xen-devel@lists.xenproject.org
References: <1465504244-17175-1-git-send-email-daniel.kiper@oracle.com>
	<1465504244-17175-2-git-send-email-daniel.kiper@oracle.com>
Cc: arvidjaar@gmail.com, eric.snowberg@oracle.com, jgross@suse.com,
	konrad.wilk@oracle.com, phcoder@gmail.com, seth.goldberg@oracle.com
From: Andrew Cooper <andrew.cooper3@citrix.com>
Message-ID: <6d1249bd-29b7-83d6-636d-7e888f88aa17@citrix.com>
Date: Thu, 9 Jun 2016 22:02:16 +0100
User-Agent: Mozilla/5.0 (Windows NT 6.1; WOW64; rv:45.0) Gecko/20100101
	Thunderbird/45.1.1
MIME-Version: 1.0
In-Reply-To: <1465504244-17175-2-git-send-email-daniel.kiper@oracle.com>
Content-Type: text/plain; charset=windows-1252
Content-Transfer-Encoding: 7bit
Sender: Andrew Cooper <amc96@hermes.cam.ac.uk>
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 131.111.8.133
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 09 Jun 2016 21:02:24 -0000

On 09/06/2016 21:30, Daniel Kiper wrote:
> Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
> ---
>  doc/multiboot.texi |    2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/doc/multiboot.texi b/doc/multiboot.texi
> index 4b92918..27e5a2f 100644
> --- a/doc/multiboot.texi
> +++ b/doc/multiboot.texi
> @@ -425,7 +425,7 @@ u32     | size              |
>  
>  @samp{type} is divided into 2 parts. Lower contains an identifier of contents of the rest of the tag.
>  @samp{size} contains the size of tag including header fields.
> -If bit @samp{0} of @samp{flags} (also known as @samp{optional}) is set if bootloader may ignore this tag if it 
> +If bit @samp{0} of @samp{flags} (also known as @samp{optional}) is set bootloader may ignore this tag if it 

As a native English speaker, I think you want to s/if/, the/ in this
case.  Neither option currently parses.

~Andrew

>  lacks relevant support.
>  Tags are terminated by a tag of type @samp{0} and size @samp{8}.
>  


