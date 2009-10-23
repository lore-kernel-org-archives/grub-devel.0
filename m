Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N1EcA-0003wu-8Q
	for mharc-grub-devel@gnu.org; Fri, 23 Oct 2009 03:31:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N1Ec8-0003wd-4Y
	for grub-devel@gnu.org; Fri, 23 Oct 2009 03:31:08 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N1Ec3-0003vr-41
	for grub-devel@gnu.org; Fri, 23 Oct 2009 03:31:07 -0400
Received: from [199.232.76.173] (port=35656 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N1Ec2-0003vo-UO
	for grub-devel@gnu.org; Fri, 23 Oct 2009 03:31:02 -0400
Received: from mail-pz0-f192.google.com ([209.85.222.192]:55295)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1N1Ec2-0000f6-KG
	for grub-devel@gnu.org; Fri, 23 Oct 2009 03:31:02 -0400
Received: by pzk30 with SMTP id 30so6549497pzk.24
	for <grub-devel@gnu.org>; Fri, 23 Oct 2009 00:31:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=U6dcId4f6DjrSf+p/6y63yyC1TjxGuN+9ZWTKo+ow3Y=;
	b=pYK7wn3LUld/L5MhQ5Glt6tYNlG/7N5a/xp+f5Qt8I01zNEBFF98Vq0wXLPrmHlaHh
	HyGhTmIMNFL++gfp942HOBaW/Ycih9RggybAuHs7BpVtOwJSioOjKXp7xEOmtt2/pwml
	XgrgAwelddv4gxNQ6Ju8pI9n0C8TUdDrMSyKw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=RrZbWgcD2FTGNlGZh6MCciuzfyQN5p/AU+vbEZs50QD/mwf8p/ic5aJ+dPC0pd+yY0
	bDXg9UyXvpgjZWxV+3fYpTgFrq+RPK4L6DxMootO8cIaISnElBFwm9UfK90VTcNNZBTD
	sa2eoui+RTssChJcsrZSmEwkGKONJ2Q+Fba44=
MIME-Version: 1.0
Received: by 10.140.188.7 with SMTP id l7mr1871510rvf.79.1256283061691; Fri, 
	23 Oct 2009 00:31:01 -0700 (PDT)
In-Reply-To: <48f46e890910222259t1c8508b3h413d69020a373f32@mail.gmail.com>
References: <ca0f59980909161355h35df69a8ra32ccc3b4b06a41f@mail.gmail.com>
	<ca0f59980910171301i59c1ae9cic26c6aa1fccec550@mail.gmail.com>
	<ca0f59980910181001m2bd8b87ck11117e8cec06b847@mail.gmail.com>
	<a5d587fb0910201220o677e522bxa277afa6c034998a@mail.gmail.com>
	<ca0f59980910202045l44646f23h511567c3b5d32878@mail.gmail.com>
	<a5d587fb0910211347p609f5aecj5f518d3c522557dd@mail.gmail.com>
	<ca0f59980910212134y2c4dd2b8pc2527d898ead34a9@mail.gmail.com>
	<a5d587fb0910220041u54517d8cm3af9eeb93b491e01@mail.gmail.com>
	<ca0f59980910220115gfdcdd43sc44a7515f477a390@mail.gmail.com>
	<48f46e890910222259t1c8508b3h413d69020a373f32@mail.gmail.com>
Date: Fri, 23 Oct 2009 15:31:01 +0800
Message-ID: <ca0f59980910230031j6bdeb36em1f5422cca6f0d2d5@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [GITGRUB] New menu interface (implementation)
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
X-List-Received-Date: Fri, 23 Oct 2009 07:31:08 -0000

On Fri, Oct 23, 2009 at 1:59 PM, Peter Cros <pxwpxw8@gmail.com> wrote:
> I don't know what is the testing status for pc machines, but I have
> grub-install problem for platform pc on Apple with the current menu sourc=
e.
>
> commit eb03e2575b2c0b1b4fd83f33a741f6fef3b93339
> Author: Bean <bean123ch@gmail.com>
> Date:=A0=A0 Wed Oct 21 01:11:27 2009 +0800
>
> Compiling for grub-pc test of menu on Apple, --wth-platform=3Dpc, I get t=
his
> stopper in grub-install (after successful make && make install). OS is
> ubuntu904 on imac81.
>
>
> pxw@im:~/src/grub/buildpc$ sudo ./grub-install --no-floppy --force /dev/s=
da
> ./grub-install: 312: realpath: not found
>
>
> ( I got the same back from start of the menu tests with git branch master=
,
> the change to realpath problem, then I went to efi tests, no problems).
>
> I had no problem --with-platform=3Dpc from the new Bazaar mirror
> bzr branch http://bzr.savannah.gnu.org/r/grub/
> =A0which=A0 compiles installs and boots grub-pc with no errors .

Hi,

My menu patch haven't synced with latest svn yet, perhaps it's some
bug fixed after my last sync. Anyway, I always create iso image when
testing pc mode, so it's possible that there is issue in grub-install
and I don't even noticed.

--=20
Bean

gitgrub home: http://github.com/grub/grub/
my fork page: http://github.com/bean123/grub/


