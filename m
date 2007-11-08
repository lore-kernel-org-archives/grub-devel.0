Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Iq6ce-0001Xz-7Y
	for mharc-grub-devel@gnu.org; Thu, 08 Nov 2007 07:36:36 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Iq6cc-0001UK-GM
	for grub-devel@gnu.org; Thu, 08 Nov 2007 07:36:34 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Iq6cY-0001MP-VR
	for grub-devel@gnu.org; Thu, 08 Nov 2007 07:36:34 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Iq6cY-0001Lw-Q9
	for grub-devel@gnu.org; Thu, 08 Nov 2007 07:36:30 -0500
Received: from wx-out-0506.google.com ([66.249.82.226])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <urjaman@gmail.com>) id 1Iq6cY-0005rP-DU
	for grub-devel@gnu.org; Thu, 08 Nov 2007 07:36:30 -0500
Received: by wx-out-0506.google.com with SMTP id s7so169389wxc
	for <grub-devel@gnu.org>; Thu, 08 Nov 2007 04:36:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=3alLZ6/59U81ZailycM3su6tNi8sCqBJkDwr6fZ5cxM=;
	b=RXE+BB8JUhdYqAAB8vhXdZpngtFpIUOUR4/Y+Zr2yopkhaUAuOdFDf86fKKulfvHunpthuLC+b9sF2eNZJdBpUxQ4rDDykv5KlASOKxEWtFHWWtmeMv4XctHlynwzRSZV5tY2CNOi8hGHm3w4T+xRPxxMiRaKA8dZFwmRkMPiS0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=cinKzd4jw0RPYN2JIgvkgzUjCyNU9Z2acOcCMzrKBJh4VJqef2wB8iQf0e9AZWXMvp9eOdGayhz99HQFwoYl6gULllySvekX1YjqPkBRyHylw6zVd3Yby0WsAqlnzMWjx0RCHfJDIEQWbYZWhTnEteSk3JOTQsH1mE7nGVW1/FU=
Received: by 10.90.70.10 with SMTP id s10mr443680aga.1194525388981;
	Thu, 08 Nov 2007 04:36:28 -0800 (PST)
Received: by 10.90.120.7 with HTTP; Thu, 8 Nov 2007 04:36:28 -0800 (PST)
Message-ID: <460f92b70711080436g79b28fc2wb0cad3197ae26e67@mail.gmail.com>
Date: Thu, 8 Nov 2007 14:36:28 +0200
From: UrJiZ <urjaman@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20071107202443.GD10337@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <460f92b70711060924qa5c9ea2tdb9c5a8240f64ba1@mail.gmail.com>
	<20071107202443.GD10337@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: grub-setup: error: Non-sector-aligned data is found in the core
	file
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 08 Nov 2007 12:36:34 -0000

On 11/7/07, Robert Millan <rmh@aybabtu.com> wrote:
<snip>
> For building a floppy use grub-mkrescue instead.
>

Used ./grub-mkrescue, but it:
a) seems not to create a filesystem on the disk image (how can i put
grub.cfg on the disk?)
b) creates 1440k floppy images by default
c) In the wiki method, there was the possibility of defining the root
device(fd0 in the guide), in the final installation i might need to
use (fd1) (bios drive 01h or "B:"), is this supported?

so for b i just modified the grub-mkrescue say count=63 in the dd
command and it creates images of the appropriate size.

the image works fine if used in qemu just with "qemu -fda image.img
-boot a", but if it is emulated truly with ROMOS using qemu option
-option-rom it halts to
"GRUB Loading kernel.......
" (eq there's a newline after "kernel....")

-- 
urjaman


