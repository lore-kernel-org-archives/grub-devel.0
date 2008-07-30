Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KOGQf-0006mC-2P
	for mharc-grub-devel@gnu.org; Wed, 30 Jul 2008 14:29:41 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KOGQc-0006lH-Pw
	for grub-devel@gnu.org; Wed, 30 Jul 2008 14:29:38 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KOGQa-0006kH-P9
	for grub-devel@gnu.org; Wed, 30 Jul 2008 14:29:37 -0400
Received: from [199.232.76.173] (port=54235 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KOGQa-0006kE-Ji
	for grub-devel@gnu.org; Wed, 30 Jul 2008 14:29:36 -0400
Received: from rv-out-0708.google.com ([209.85.198.249]:47005)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <lordhabbit@gmail.com>) id 1KOGQa-00077J-A7
	for grub-devel@gnu.org; Wed, 30 Jul 2008 14:29:36 -0400
Received: by rv-out-0708.google.com with SMTP id k29so138894rvb.6
	for <grub-devel@gnu.org>; Wed, 30 Jul 2008 11:29:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=X6Y5jkOWe/TnPL+IGe3jdJ26fz/yxdQKBz3BbDSa0hk=;
	b=EvI79NNqNqli2Wt6IhwlLn19mESoZe8hhSRKJmW/mGnAAEPdTnyvvKoMLtZeFdmFo2
	7YuTA8hyv0l8K1sIl2M0m6mSKaeLCOoSOjlTnPE2G9ViT2WMKXKmKhA/CrOfTy1vagBU
	KeasUWmVgdNgq1wPKaaMrPhH3vm9dFgGvKYz8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=Mz1jfP4KB6TnxzRhEDElAanUwbm+hhGtelqFeJrZaGvkPwQEHniHIGhUTBD2FwjR53
	KOMq1+lBW3pZZxcFJWznpcBiUrpolH9w+gMChCcyOTKK3EDorOkjJMWvlg99IIrkrHuw
	vjHMlr9iFa7q77CKf17dpkuvCl/Uf2b551Nx8=
Received: by 10.141.203.7 with SMTP id f7mr4675811rvq.7.1217442574496;
	Wed, 30 Jul 2008 11:29:34 -0700 (PDT)
Received: by 10.140.139.2 with HTTP; Wed, 30 Jul 2008 11:29:34 -0700 (PDT)
Message-ID: <bda1cfca0807301129mff809betb58e64b28ac99d66@mail.gmail.com>
Date: Wed, 30 Jul 2008 20:29:34 +0200
From: "=?UTF-8?Q?Javier_Mart=C3=ADn?=" <lordhabbit@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <641957.26395.qm@web31601.mail.mud.yahoo.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <641957.26395.qm@web31601.mail.mud.yahoo.com>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Windows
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
X-List-Received-Date: Wed, 30 Jul 2008 18:29:39 -0000

2008/7/30 Viswesh S <viswesh_vichu@yahoo.com>:
> The problem is that, I am not able to boot windows by this configuration.
>
>
>
> I am getting the error
>
>
>
> "A disk read Error Occurred"
>
>
>
> If I make the windows disk as the first boot device,then windows is coming
> up properly.
Drivemap module to the rescue!! ^^
Hoping to resurrect the discussion about it, I developed the module
for just that purpose: I have a similar configuration, in which
Windows refuses to boot if its drive is not "the first BIOS drive".

In some cases and versions of Windows you can make it work without the
drivemap module with:
menuentry "Windows" {
    set root=(hd1,1)
    chainloader +1
}
But not all versions of NTLDR obey the "boot drive" parameter passed
in DL: in GRUB legacy, this was solved by the "map" command which made
Windows believed it was booting from the first BIOS drive by
intercepting all BIOS I/O calls and mapping the drive numbers - the
proposed "drivemap" module does the same in GRUB2, but it's not been
accepted yet (ahem xD).

>
>
>
> Hence I feel this is something to do with the grub2 configuration which is
> missing.
>
>
>
> If any needs any information(about my machine) to configure grub2 for
> windows,please let me know.
>
>
>
> Regards,
>
>
>
> Viswesh
>
> ----- Original Message ----
> From: Pavel Roskin <proski@gnu.org>
> To: The development of GRUB 2 <grub-devel@gnu.org>
> Sent: Wednesday, 30 July, 2008 11:39:56 PM
> Subject: Re: Windows
>
> On Wed, 2008-07-30 at 11:00 -0700, Viswesh S wrote:
>> menuentry "Windows" {
>>    chainloader (hd1,1)+1
>> }
>>
>> Is all this is sufficient or is there anything else I should add.
>
> I think you are better off describing the problem, not asking others to
> guess what could be wrong without knowing what the problem is.
>
> --
> Regards,
> Pavel Roskin
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
> ________________________________
> Add more friends to your messenger and enjoy! Invite them now.
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>


