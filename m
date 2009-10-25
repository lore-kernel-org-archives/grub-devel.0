Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N1rLR-0006h0-Dj
	for mharc-grub-devel@gnu.org; Sat, 24 Oct 2009 20:52:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N1rLP-0006fe-Hh
	for grub-devel@gnu.org; Sat, 24 Oct 2009 20:52:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N1rLL-0006eT-TM
	for grub-devel@gnu.org; Sat, 24 Oct 2009 20:52:27 -0400
Received: from [199.232.76.173] (port=52601 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N1rLL-0006eP-RD
	for grub-devel@gnu.org; Sat, 24 Oct 2009 20:52:23 -0400
Received: from mail-fx0-f228.google.com ([209.85.220.228]:54413)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <richardvoigt@gmail.com>) id 1N1rLL-0007Yi-FK
	for grub-devel@gnu.org; Sat, 24 Oct 2009 20:52:23 -0400
Received: by fxm28 with SMTP id 28so11408303fxm.42
	for <grub-devel@gnu.org>; Sat, 24 Oct 2009 17:52:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=QxsQibrSW4oWGsX2a2REmhLPfoBLz36uAz5RKx8RS8A=;
	b=nOWv/FptiEvMzh5P4C4Zb68p1kh5FeyZDuRQ1hmsQwa+5UHUlSGkbTDMN73bxwwmsH
	jmSAQsJ2kcjRdxAdVDU84UzweGtP4kvCxmKXkgNaLVRYUrb3pmrQ+SdVnAZttzUKZGwA
	7kmbQoLDGYTdS9W5curlbyK8JK9alsCw1kzKc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=Xx9we3Et3DFWXLOdx1TUihY/3hmlbyQSvAi2D6ew1ZiF2PCvJdLoy8Q+I/6RHziptM
	WoHeIU748xQi9DtnFcBC/NWOWSNjzp/TQVgurhNvPkeVZDQcpGJJpb91kHxButoDRFt8
	YLVDoMHw65wYxVD/ZIRtKJ0yYNiWQeTS+DHDc=
MIME-Version: 1.0
Received: by 10.239.142.147 with SMTP id g19mr1091030hba.189.1256431942451; 
	Sat, 24 Oct 2009 17:52:22 -0700 (PDT)
In-Reply-To: <4AE39DEE.3050505@zbh.uni-hamburg.de>
References: <4AB65A8C.9020809@zbh.uni-hamburg.de>
	<4ADCC668.4090006@zbh.uni-hamburg.de>
	<ca0f59980910192031w768038ua911b141271ff559@mail.gmail.com>
	<4AE2D260.3020300@zbh.uni-hamburg.de>
	<ca0f59980910240317l6a68b826k2011dd494199c2c8@mail.gmail.com>
	<4AE2D75D.8030306@zbh.uni-hamburg.de>
	<ca0f59980910240338g792b69c8md70caf553eed458d@mail.gmail.com>
	<4AE38EB4.7020502@zbh.uni-hamburg.de>
	<2e59e6970910241734h750760cwf508ff8d205889c4@mail.gmail.com>
	<4AE39DEE.3050505@zbh.uni-hamburg.de>
Date: Sat, 24 Oct 2009 19:52:22 -0500
Message-ID: <2e59e6970910241752s1dd24adft314b9c758aefac45@mail.gmail.com>
From: "richardvoigt@gmail.com" <richardvoigt@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Macbook, Efi, Display mode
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
X-List-Received-Date: Sun, 25 Oct 2009 00:52:27 -0000

On Sat, Oct 24, 2009 at 7:38 PM, Stefan Bienert
<bienert@zbh.uni-hamburg.de> wrote:
> richardvoigt@gmail.com wrote:
>>> I have an idea what might be wrong in my gentoo kernel. I hope I find
>>> the time for a little bit of testing, tomorrow.
>>
>> Did you compile it yourself (emerge
>> gentoo-sources/vanilla-sources/hardened-sources then make menuconfig
>> then make bzImage) or did you use genkernel?
>
> I just used gentoo-ources without any patching by myself.

Then you should be able to add EFI display support quite easily during
the "make menuconfig" step

>
> greetings,
>
> Stefan
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


