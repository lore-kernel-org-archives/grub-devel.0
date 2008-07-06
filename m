Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KFLug-00077M-36
	for mharc-grub-devel@gnu.org; Sun, 06 Jul 2008 00:31:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KFLue-00077H-O6
	for grub-devel@gnu.org; Sun, 06 Jul 2008 00:31:48 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KFLud-000775-BY
	for grub-devel@gnu.org; Sun, 06 Jul 2008 00:31:47 -0400
Received: from [199.232.76.173] (port=43971 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KFLud-000772-6X
	for grub-devel@gnu.org; Sun, 06 Jul 2008 00:31:47 -0400
Received: from ag-out-0708.google.com ([72.14.246.244]:41750)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KFLud-0002g4-06
	for grub-devel@gnu.org; Sun, 06 Jul 2008 00:31:47 -0400
Received: by ag-out-0708.google.com with SMTP id 31so10927721agc.10
	for <grub-devel@gnu.org>; Sat, 05 Jul 2008 21:31:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=L8e6nr/XeShufD6758XPHQmz7d9gOxbEeUoOFyHkVDg=;
	b=aDvTskasCO6hgADWCU+StmoWWmi64fKMmXciMpzujknoBwHDfrAEQGOLDIGdCto+Fn
	k7AQNvCPynETOU9Nisx+rvEQVw+3LR8naDPbYWtlIC4/TocbIWCTwgq1PV8BiTPiYrMZ
	D7Xjykh78Do3Ow3aaKqhXSbwQd/skCvgjPKtM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=qK4Y8jxn3DEUs3aWNYwoJbnpZktfWAGdZs0TI5Am7OBCiuGYqF4MCBL6sTsDW4AHng
	JB7CBvTZvqSKafHqXbE5A5voCLmv2YnFtExRhHRCJzvo29NhhV0DB42rXbh8iedFh6DC
	xVd8wywRwp+/4+emB9J4AdLpS05mycXdy1mo8=
Received: by 10.110.11.1 with SMTP id 1mr1429105tik.2.1215318702354;
	Sat, 05 Jul 2008 21:31:42 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Sat, 5 Jul 2008 21:31:42 -0700 (PDT)
Message-ID: <ca0f59980807052131s5ecaabb6ge04e1a0299d4fab0@mail.gmail.com>
Date: Sun, 6 Jul 2008 12:31:42 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <486FFD84.5000607@isaac.cedarswampstudios.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980806201004w5dbd072n7032dbb16d89cf2@mail.gmail.com>
	<48616E3E.5010508@isaac.cedarswampstudios.org>
	<ca0f59980806242349j376650a9h29920c2aed41b92f@mail.gmail.com>
	<48623F1B.4090801@isaac.cedarswampstudios.org>
	<ca0f59980806250654g5a19ecf7r21f0f3d4441ff3b6@mail.gmail.com>
	<486617C1.3040705@isaac.cedarswampstudios.org>
	<ca0f59980806280455u3fb0afe9s40bc502339c21f89@mail.gmail.com>
	<486820D7.2030404@isaac.cedarswampstudios.org>
	<ca0f59980806292205r7e7a000bs35c014e866471d92@mail.gmail.com>
	<486FFD84.5000607@isaac.cedarswampstudios.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] New x86_64 EFI patch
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
X-List-Received-Date: Sun, 06 Jul 2008 04:31:49 -0000

On Sun, Jul 6, 2008 at 7:02 AM, Isaac Dupree
<id@isaac.cedarswampstudios.org> wrote:
> Bean wrote:
>>
>> Hi,
>>
>> Perhaps you can also try the binary version at:
>>
>> http://grub4dos.sourceforge.net/grub2/grub.efi.1
>>
>> A friend of mine have tested in in 32-bit EFI firmware, there is no
>> problem for him.
>
> It confuses me!  I could boot it from refit as EFI.  Then it claimed to be
> GRUB 0.97.  The "help" looked slightly different that what I was familiar
> with (but I've never used grub1 so I don't know...); and `reboot` worked.  I
> didn't test more yet.. should I?

Hi,

That's the fedora efi loader, have you used the right file ?

BTW, you need to rename it as grub.efi, refit can't find files with .1 suffix.

-- 
Bean


