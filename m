Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KJVMx-00058F-U6
	for mharc-grub-devel@gnu.org; Thu, 17 Jul 2008 11:26:11 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KJVMv-00057y-Kb
	for grub-devel@gnu.org; Thu, 17 Jul 2008 11:26:09 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KJVMr-00057Z-UK
	for grub-devel@gnu.org; Thu, 17 Jul 2008 11:26:08 -0400
Received: from [199.232.76.173] (port=48806 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KJVMr-00057W-O4
	for grub-devel@gnu.org; Thu, 17 Jul 2008 11:26:05 -0400
Received: from ti-out-0910.google.com ([209.85.142.190]:25123)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KJVMr-0007Ev-44
	for grub-devel@gnu.org; Thu, 17 Jul 2008 11:26:05 -0400
Received: by ti-out-0910.google.com with SMTP id u5so3053953tia.10
	for <grub-devel@gnu.org>; Thu, 17 Jul 2008 08:26:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=/SsPy62bvc+5VOHVTNpvoF6JwrF0UmD/JpV0JdUeDEo=;
	b=w6od4jiaIFkE77aZo1yC8YWJKDOP2LUdCOckIsY7DBuHCwWwPei1WalTVyke0uV1Qj
	4L7MKJlvbz2FpFaRKtLMqT2d1Hla74OCDWVQ2pxpMd3LCc6ICu03xD72TCmE+L7PDLfO
	etfP6OdZdakubrFtl1OyOfW2kOlfjEACBoHGM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=M/yIzZoFuQZiD2LKv9dDQQjPzzkJMw6AS63lOL+8Kc0vlg8rr1+Ci9qdgmjp1eOQbI
	uMOWhn7Ju9EKEU33MiJz9zQProUej8QRVba8Dchz6R/4LcBcqAZGLSDduwrI9U1tBudu
	a56EoqycJMgYiBUxAz8tgpY2rKWN8cvwkP4pE=
Received: by 10.110.52.1 with SMTP id z1mr1347790tiz.11.1216308363047;
	Thu, 17 Jul 2008 08:26:03 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Thu, 17 Jul 2008 08:26:02 -0700 (PDT)
Message-ID: <ca0f59980807170826i58c39724w5e9a32a461f307b6@mail.gmail.com>
Date: Thu, 17 Jul 2008 23:26:02 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1216308135.16120.5.camel@dv>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
References: <ca0f59980806280455u3fb0afe9s40bc502339c21f89@mail.gmail.com>
	<486FFD84.5000607@isaac.cedarswampstudios.org>
	<ca0f59980807052131s5ecaabb6ge04e1a0299d4fab0@mail.gmail.com>
	<487392C9.40208@isaac.cedarswampstudios.org>
	<ca0f59980807080931j158f133dpe08c964bf8e806d1@mail.gmail.com>
	<20080712144131.GE25455@thorin>
	<ca0f59980807120816j1cc3dfaewe18960abfa20091f@mail.gmail.com>
	<ca0f59980807120826x59b20111sb5c126a922ab60f@mail.gmail.com>
	<1216306949.21767.20.camel@localhost> <1216308135.16120.5.camel@dv>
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
X-List-Received-Date: Thu, 17 Jul 2008 15:26:10 -0000

On Thu, Jul 17, 2008 at 11:22 PM, Pavel Roskin <proski@gnu.org> wrote:
> On Thu, 2008-07-17 at 17:02 +0200, Javier Mart=EDn wrote:
>> El jue, 17-07-2008 a las 17:50 +0800, Bean escribi=F3:
>> > Committed.
>> >
>> Seemingly, the fact that there is now separate recognition for "x86_64"
>> machine types has borked the current build system in amd64 PCs:
>>
>> $ make
>> ./config.status --recheck
>> running CONFIG_SHELL=3D/bin/bash /bin/bash ../src/configure
>> --prefix=3D/home/javier/Proyectos/grub/build/out/  --no-create
>> --no-recursion
>> checking build system type... x86_64-unknown-linux-gnu
>> checking host system type... x86_64-unknown-linux-gnu
>> checking target system type... x86_64-unknown-linux-gnu
>> configure: error: unsupported machine type
>> make: *** [config.status] Error 1
>
> I've just noticed that.  I think x86_64 should default to "i386-pc"
> platform.  I'll have a look how to do it nicely.

I have the following in configure.ac:

if test "x$platform" =3D "xefi" ; then
  case "$target_cpu" in
    i386) ;;
    x86_64) target_m64=3D1 ;;
    *) AC_MSG_ERROR([unsupported CPU type for EFI]) ;;
  esac
else
  case "$target_cpu" in
    i386) ;;
    x86_64) target_cpu=3Di386 target_m32=3D1 ;;
    powerpc) ;;
    powerpc64) target_cpu=3Dpowerpc target_m32=3D1;;
    sparc64) ;;
    *) AC_MSG_ERROR([unsupported CPU type]) ;;
  esac
fi

If platform is not efi, x86_64 will become i386, perhaps there is
something I miss ?

--=20
Bean


