Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K0JL2-0000Dg-6Q
	for mharc-grub-devel@gnu.org; Sun, 25 May 2008 12:44:52 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K0JL0-0000Da-7s
	for grub-devel@gnu.org; Sun, 25 May 2008 12:44:50 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K0JKy-0000DO-67
	for grub-devel@gnu.org; Sun, 25 May 2008 12:44:48 -0400
Received: from [199.232.76.173] (port=41902 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K0JKy-0000DL-1D
	for grub-devel@gnu.org; Sun, 25 May 2008 12:44:48 -0400
Received: from ti-out-0910.google.com ([209.85.142.191]:64791)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K0JKx-0007U5-Kh
	for grub-devel@gnu.org; Sun, 25 May 2008 12:44:47 -0400
Received: by ti-out-0910.google.com with SMTP id u5so1963748tia.10
	for <grub-devel@gnu.org>; Sun, 25 May 2008 09:44:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=SH5kCto+bjdIwXhMTmp2B8Po4cgMpjGop6AQpRA4rWE=;
	b=Im78HXTGrJ3V5GxFgPrimF8+yy+8CnELBHOc6OYv8CIvNXrhcgf4egsvQNqAQ2VlLifqJjUQot+oD4jgLVwcigkPZfzx3KJV0F+3WCgZ/UwQAaUZU/tFNvH7Gdn0jIRbPEIYu1Hheygt+1ZIBcci84h1xy7tZjNlYXhJ+nDXA7I=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=a75Wq7YlvJKinN9rO2PpwHO18buz3/xTlEkW7u1BNRojLaEcQwS3R4a6wJ6z37tNA12jiqFQaQrTn/pn4UlREVz2k3TVnOwj2TbnSIovXbWeWjhemfEf+uiBrBFtyjrP/SipYmcQ4KxQzFOUzewMXCrRF/iBMYOK+HLLlHrSLoM=
Received: by 10.110.26.20 with SMTP id 20mr486030tiz.20.1211733885088;
	Sun, 25 May 2008 09:44:45 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Sun, 25 May 2008 09:44:45 -0700 (PDT)
Message-ID: <ca0f59980805250944h31c183a6lfe0cbb09007b6aa9@mail.gmail.com>
Date: Mon, 26 May 2008 00:44:45 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <48398A66.5010902@isaac.cedarswampstudios.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980805250432u2a98b224of9aa709fc0db6510@mail.gmail.com>
	<48398A66.5010902@isaac.cedarswampstudios.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: x86_64 EFI support for grub2 ?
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
X-List-Received-Date: Sun, 25 May 2008 16:44:50 -0000

On Sun, May 25, 2008 at 11:48 PM, Isaac Dupree
<id@isaac.cedarswampstudios.org> wrote:
> (oh, since I'm running a 32-bit Linux on my 64-bit machine right now, I'm
> not sure if I'll actually be a useful tester?)

BTW, it's really easy to test efi image with the latest refit. Just
install refit 0.11 in OS X, and it would be used as the default boot
manager. Then, copy an efi image to / or /efi/xxxx/ of any
fat/ext2/ext3/hfs+/reiserfs partition (remember to install the fs
module, though), and it show up automatically in the boot menu.

You can verify it with refit 0.9 which use ia32 image. Download the
binary package, extract refit.efi to the root directory, and it should
be in the menu. When you choose it, it would say unsupported image.

-- 
Bean


