Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NGgti-0006hB-N6
	for mharc-grub-devel@gnu.org; Fri, 04 Dec 2009 17:45:10 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NGgtg-0006gi-UJ
	for grub-devel@gnu.org; Fri, 04 Dec 2009 17:45:08 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NGgtc-0006fr-5P
	for grub-devel@gnu.org; Fri, 04 Dec 2009 17:45:08 -0500
Received: from [199.232.76.173] (port=43975 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NGgtb-0006fo-WE
	for grub-devel@gnu.org; Fri, 04 Dec 2009 17:45:04 -0500
Received: from mail-fx0-f213.google.com ([209.85.220.213]:37566)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <richardvoigt@gmail.com>) id 1NGgtb-00050B-Ny
	for grub-devel@gnu.org; Fri, 04 Dec 2009 17:45:03 -0500
Received: by fxm5 with SMTP id 5so3019377fxm.8
	for <grub-devel@gnu.org>; Fri, 04 Dec 2009 14:45:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=fWBw03EXBI25LwHpNmVTKVl9UmdDaaxwYcn0AyYodjQ=;
	b=UCf/kzjqfQsF9M1gMYEmnOgYKYyoMPsGmuoV32Q4x8sNt7xtvr/HhHGGWawkC8JN7N
	Gn0sO3B9Y2XVTWeTmOdlYvElZHjMw6PDkq8ylJ4MSVgZN9Iyswx7zbja5uYOJYHNxoyX
	YPNMMSHICFT29bexamMYgmJMJQR+VQ43ZuX6k=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=YZpAu9MX9L9IHYAyYOPKEQxt11+xtsTz7jBcwy18NF+M6LRXU4dZEsGCyFCxf8GeZD
	PXvveOZzTQ/40Mi9ZyCvgWi4blyLGOoEMFPDaXmBa1ithVRSKoRD8v6xjwLBIVued5J0
	VsNXxCgGNVrQxk4zfq0PzYv78Nwl2l4Kb5UzM=
MIME-Version: 1.0
Received: by 10.239.244.4 with SMTP id k4mr372864hbq.193.1259966701828; Fri, 
	04 Dec 2009 14:45:01 -0800 (PST)
In-Reply-To: <20091204213649.GP1528@thorin>
References: <20091202202646.GD23641@turki.gavron.org>
	<4B17D641.4070000@gmail.com>
	<2e59e6970912031627h5c9839b7wcf01171ee7574c8c@mail.gmail.com>
	<20091204213649.GP1528@thorin>
Date: Fri, 4 Dec 2009 16:45:01 -0600
Message-ID: <2e59e6970912041445h603dc278m160695b832121b5@mail.gmail.com>
From: "richardvoigt@gmail.com" <richardvoigt@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: USB device not seen by grub
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 04 Dec 2009 22:45:09 -0000

On Fri, Dec 4, 2009 at 3:36 PM, Robert Millan <rmh@aybabtu.com> wrote:
> On Thu, Dec 03, 2009 at 06:27:07PM -0600, richardvoigt@gmail.com wrote:
>> 2009/12/3 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>=
:
>> > Chris Jones wrote:
>> >> I am trying to have grub boot off a partition on a USB stick.
>> >>
>> >>
>> > You can't chainload to disk invisible by BIOS. But you can load
>> > supported OSes from it.
>>
>> What would be necessary to enable chainload to such devices? =C2=A0Insta=
ll
>> an IRQ 19 handler?
>
> Yeah, something like that. =C2=A0In essence, GRUB acting as a BIOS. =C2=
=A0Sounds awful,
> but hey we already have "efiemu".

As Vladimir says, the legacy grub "map" command must already be
installing such a hook (although it proxies implementation to the
existing BIOS after changing the drive number, rather than calling a
grub storage driver).

>
>> Invoke the extension ROM of the host adapter so
>> that it hooks IRQ 19?
>
> There's usually no such ROM. =C2=A0Except for adapters that come in discr=
ete
> PCI cards. =C2=A0And even then, I doubt it's always present.

There are actually quite a lot of devices like this.  Most notebooks
have broken BIOS that won't load the extension ROM from a PCMCIA slot,
if grub could do so it would enable booting from a wide variety of
PCMCIA/CardBus/ExpressCard-to-SCSI/SATA/USB adapters.

Here's one example that I happen to own, and got frustrated with
system BIOS not allowing boot from expansion card:
http://www.newegg.com/Product/Product.aspx?Item=3DN82E16820161325&cm_re=3DS=
olidGO-_-20-161-325-_-Product

I'm fairly sure there is an extension BIOS because some people report
being able to boot from it, however most laptops cannot.

>
> --
> Robert Millan
>
> =C2=A0The DRM opt-in fallacy: "Your data belongs to us. We will decide wh=
en (and
> =C2=A0how) you may access your data; but nobody's threatening your freedo=
m: we
> =C2=A0still allow you to remove your data and not access it at all."
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


