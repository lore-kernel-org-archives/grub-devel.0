Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K0yCx-0005da-PL
	for mharc-grub-devel@gnu.org; Tue, 27 May 2008 08:23:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K0yCw-0005dB-PD
	for grub-devel@gnu.org; Tue, 27 May 2008 08:23:14 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K0yCv-0005cM-99
	for grub-devel@gnu.org; Tue, 27 May 2008 08:23:14 -0400
Received: from [199.232.76.173] (port=50220 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K0yCv-0005cJ-5t
	for grub-devel@gnu.org; Tue, 27 May 2008 08:23:13 -0400
Received: from ti-out-0910.google.com ([209.85.142.185]:44425)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K0yCu-00061H-Fc
	for grub-devel@gnu.org; Tue, 27 May 2008 08:23:13 -0400
Received: by ti-out-0910.google.com with SMTP id u5so2898960tia.10
	for <grub-devel@gnu.org>; Tue, 27 May 2008 05:23:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=q8AlUjjAsftMUaFYtalkDXhtw/rOHESb2qrqpstum04=;
	b=N0d8p81mZSm8g+mLBlCjfvfzJKaT2iMUBPmXYP6mjLboTCYVTpnPpHJICpGZgPPkjB4lO8eWXsExSwDufSfHp8W1BN5OWfeNNVT0gFQ9suXkN730HC2DFDlpjCvniK40M64lRYiKEIz00Nw13OTG4wDDiu8we4iXs0X1hfP2j/0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=a4w0qdBkD1BfZ35nyPb2hgmP752xoUKW12MTb/ArhipWxU6jLc2N+VXenfblL/ag6naQgQKd2Aih/SVj2QfegtjxqLHZoe0pyOF1k9YoB36tGQPXMgSeyRaDa1qYT0X3carLSES5yppmuNab1fpGk4LZ4IfMwUQ9h+rhxu4KnPs=
Received: by 10.110.15.9 with SMTP id 9mr184714tio.50.1211890989852;
	Tue, 27 May 2008 05:23:09 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Tue, 27 May 2008 05:23:09 -0700 (PDT)
Message-ID: <ca0f59980805270523w7b28818ewc789d16d00588b91@mail.gmail.com>
Date: Tue, 27 May 2008 20:23:09 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <483BF949.6020708@isaac.cedarswampstudios.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980805250432u2a98b224of9aa709fc0db6510@mail.gmail.com>
	<48398A66.5010902@isaac.cedarswampstudios.org>
	<ca0f59980805250944h31c183a6lfe0cbb09007b6aa9@mail.gmail.com>
	<483ABA62.6080308@isaac.cedarswampstudios.org>
	<ca0f59980805260723r12e3b828y7a45b89c48786fe7@mail.gmail.com>
	<483B0B53.1090001@isaac.cedarswampstudios.org>
	<ca0f59980805261243k5a4baf59m61d6b8539bcc4c64@mail.gmail.com>
	<483BDDD2.1010608@isaac.cedarswampstudios.org>
	<ca0f59980805270338qfd3492cnc100759195b51a42@mail.gmail.com>
	<483BF949.6020708@isaac.cedarswampstudios.org>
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
X-List-Received-Date: Tue, 27 May 2008 12:23:15 -0000

On Tue, May 27, 2008 at 8:06 PM, Isaac Dupree
<id@isaac.cedarswampstudios.org> wrote:
> are we unable to (because refit uses the MacOS X toolchain (?) and we
> don't), or we just have no interest in doing so (because installers can have
> the smarts of figuring out which arch the firmware expects for the image?)
> ?

It's possible to create multiple arch image, but it requires some
extra work. We need to compile i386-efi and x86_64-efi separately,
then use a tool to merge them. This can't be done in a single step.

-- 
Bean


