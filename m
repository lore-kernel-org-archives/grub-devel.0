Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Hs6rm-0005hn-KH
	for mharc-grub-devel@gnu.org; Sat, 26 May 2007 20:44:14 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Hs6rl-0005hi-AS
	for grub-devel@gnu.org; Sat, 26 May 2007 20:44:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Hs6rj-0005hD-4V
	for grub-devel@gnu.org; Sat, 26 May 2007 20:44:12 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Hs6ri-0005hA-Vh
	for grub-devel@gnu.org; Sat, 26 May 2007 20:44:11 -0400
Received: from an-out-0708.google.com ([209.85.132.240])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jerone@gmail.com>) id 1Hs6ri-00057q-HH
	for grub-devel@gnu.org; Sat, 26 May 2007 20:44:10 -0400
Received: by an-out-0708.google.com with SMTP id c25so309463ana
	for <grub-devel@gnu.org>; Sat, 26 May 2007 17:44:09 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=JKYMwLj2AqBbFXGVCb9PsdZWK7dyU/b+a6X+mGxRD1P9PpKyhoTWQkLejNPnGTN/ZknXHVoLQa52BE34b3FISlX87yywfD1BtAap9R2n61EuZUe2aq7DlVfBLv6RW3RGRGVUI5r3r4BRO4g6ksvMPTLvMWSIsuuxl1pRQ9wlzcA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=AhHI4LsFsNZdXJdXOFF4rNhkm87iYRawja9OYNWy2bVGHmhdACFvy0yAJ1S7ieT+gzzb4h97N+d9+SR9NhKofCd5GgyaNRk/fWloQj5f/8GVv8rimujSDir2Wr6KJy/Q4t335aL2t8X2dui72a3i1TeDVMlC9If04JoE7pw7UHs=
Received: by 10.100.124.5 with SMTP id w5mr3720379anc.1180226649783;
	Sat, 26 May 2007 17:44:09 -0700 (PDT)
Received: by 10.100.137.9 with HTTP; Sat, 26 May 2007 17:44:09 -0700 (PDT)
Message-ID: <9f50a7a00705261744r51448922l5cd4bdab8eda65f7@mail.gmail.com>
Date: Sat, 26 May 2007 19:44:09 -0500
From: "Jerone Young" <jerone@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <87k5uvrtdt.wl@dekkers.cx>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <465322F0.5020109@freemail.gr>
	<9f50a7a00705261614w45d6fa3dt96fb96102d33a1f4@mail.gmail.com>
	<87k5uvrtdt.wl@dekkers.cx>
X-detected-kernel: Linux 2.6 (newer, 2)
Subject: Re: installing on x86_64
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
X-List-Received-Date: Sun, 27 May 2007 00:44:13 -0000

Really..exactly waht distro and gcc version are you using. There is
still lack for _start with compiling 32-bit binaries using gcc x86-64.
I'm currently been testing on Fedora Core 7 beta and I see the problem
consistently (though I do need to update it some). Others have
reported the problem in the past also. What I do need to know is how
you are successfully compiling it . Is your gcc version less then 4.x
?

On 5/26/07, Jeroen Dekkers <jeroen@vrijschrift.org> wrote:
> At Sat, 26 May 2007 18:14:23 -0500,
> Jerone Young wrote:
> >
> > Are you sure you did this on an x86-64 install. Current CVS still
> > suffers from the not being able to properly compile on x86-64 systems.
>
> It compiles fine here... are you sure your compiler can generate
> 32-bit code?
>
> Jeroen Dekkers
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


