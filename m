Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MDcV4-0000CH-KJ
	for mharc-grub-devel@gnu.org; Mon, 08 Jun 2009 06:54:47 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MDcV2-0000Az-Oh
	for grub-devel@gnu.org; Mon, 08 Jun 2009 06:54:44 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MDcUx-00007V-M7
	for grub-devel@gnu.org; Mon, 08 Jun 2009 06:54:44 -0400
Received: from [199.232.76.173] (port=44848 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MDcUx-00007M-Ih
	for grub-devel@gnu.org; Mon, 08 Jun 2009 06:54:39 -0400
Received: from mail-fx0-f217.google.com ([209.85.220.217]:55842)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MDcUv-0006ik-S1
	for grub-devel@gnu.org; Mon, 08 Jun 2009 06:54:39 -0400
Received: by fxm17 with SMTP id 17so719671fxm.42
	for <grub-devel@gnu.org>; Mon, 08 Jun 2009 03:54:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=u9nH59cXkQVMkMIQsxJzI6izi2h76Qh39EuodgnTjm0=;
	b=nR+2wc114J5threwvObWMqkzxoZTLxUXx0ZH3kbBuUkxAXWY6DcKelyJEHD/49JqnH
	gevr9pOqtxy6El3i7X+2JdQKujp5ExEN+K3UOlIYWOLLmUUhtzOJ0qm0NwPlbF2jsqf8
	gxf17K8xHdNX1zZjmZCMp7hQ5kjD9E1i0xspY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=wbtzpuKOWGsF/5t0pdGGOqAuNCoUQucrtGilIfAQM01dqT0Y9qSCbXjVKq8lUFUR+l
	hnHldallfLZd6hADKWL23SKInGcltK/p+IxVpdsP3VNNafLXsLP06Z5GnJLEmnl2RSt0
	2FlEgHDneBqNPVYvIeYwttLTKuSMoq3eQ2Wqs=
MIME-Version: 1.0
Received: by 10.204.97.204 with SMTP id m12mr6517638bkn.185.1244458475330; 
	Mon, 08 Jun 2009 03:54:35 -0700 (PDT)
In-Reply-To: <1244390152.27559.13.camel@mj>
References: <1244389079.3791.7.camel@fz.local> <1244390152.27559.13.camel@mj>
Date: Mon, 8 Jun 2009 12:54:35 +0200
Message-ID: <d7ead6de0906080354p77f7fa5fka998379c8bfa9cb0@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] add drivemap support to 30_os-prober.in and use UUIDs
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
X-List-Received-Date: Mon, 08 Jun 2009 10:54:45 -0000

On Sun, Jun 7, 2009 at 5:55 PM, Pavel Roskin<proski@gnu.org> wrote:
> On Sun, 2009-06-07 at 17:37 +0200, Felix Zielcke wrote:
>> Attached patch uses `prepare_grub_to_access_device' to set the root in
>> the generated entrys.
>> And it adds drivemap to the chainload ones, if root isn't (hd0).
>>
>> The Debian grub-installer adds map only with Dos and Windows, should I
>> do the same or is it okay to do it for all?
>
> Perhaps it would be better to avoid it when it's not needed. =A0But it ma=
y
> be tricky to determine what bootloader we are using.
>
> Let's do it always and eliminate the cases where it's harmful or
> definitely useless.
Drivemapping isn't good per se. It's more like unfortunate need.
However it should always be safe to drivemap because AFAIK no OS
relies on particular drive ordering except 0x80 being booting drive.
However this entry will fail unless my drivemap fix is incorporated
>
>> -# update-grub helper script.
>> +# grub-mkconfig helper script.
>> Does this needs to be mentioned in ChangeLog?
>
> The standard says:
>
> 'When you change just comments or doc strings, it is enough to write
> an entry for the file, without mentioning the functions. =A0Just "Doc
> fixes" is enough for the change log.'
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



--=20
Regards
Vladimir 'phcoder' Serbinenko


