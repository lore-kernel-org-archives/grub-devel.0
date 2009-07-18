Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MSF9I-00015M-8g
	for mharc-grub-devel@gnu.org; Sat, 18 Jul 2009 15:00:44 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MSF9G-00013e-FJ
	for grub-devel@gnu.org; Sat, 18 Jul 2009 15:00:42 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MSF9C-00010a-Ex
	for grub-devel@gnu.org; Sat, 18 Jul 2009 15:00:42 -0400
Received: from [199.232.76.173] (port=56100 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MSF9C-00010X-AK
	for grub-devel@gnu.org; Sat, 18 Jul 2009 15:00:38 -0400
Received: from mail-bw0-f219.google.com ([209.85.218.219]:60729)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MSF9B-00058a-Lp
	for grub-devel@gnu.org; Sat, 18 Jul 2009 15:00:37 -0400
Received: by bwz19 with SMTP id 19so1586324bwz.42
	for <grub-devel@gnu.org>; Sat, 18 Jul 2009 12:00:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=JbHD6gKaDMi47uOiIrYsCnh3Ai5GmAg9HNvq8flJoy4=;
	b=gy8U+VPLXeKdKPjpe7vVxv6KkZdwm3upQKCA866LMewHf083jR24gX1UMoIujKDlYU
	nYgRPoAagzLhFvpVIkd4HlNS94Hjm53suJB0rR7OEG4+0g1RDqNZSYqM98GP1MtmM8ui
	1wYWSryPE1UPds4TgLaO+YolQkmO4RwFKkLT8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=s2QMpv+Kv7alv9JkvOj2dmnp5IYxtIRgZzvw7IlhG8rrievPZL3Skiaiifhwn27FB5
	w3hOursUDGuZtTyw8Ia0pntflKd+wO7HW1JqYKxq/QOUUa6amLzOPOFz+ahACm/f7XlL
	UII/n8XDbnHuMxj5NlRI25ejXTu2ySG66xvR0=
MIME-Version: 1.0
Received: by 10.204.71.134 with SMTP id h6mr2379733bkj.70.1247943636493; Sat, 
	18 Jul 2009 12:00:36 -0700 (PDT)
In-Reply-To: <20090718184255.GG8867@thorin>
References: <d7ead6de0907170941v377b4a95x283714d43fe6d885@mail.gmail.com>
	<20090718184255.GG8867@thorin>
Date: Sat, 18 Jul 2009 21:00:36 +0200
Message-ID: <d7ead6de0907181200i4f802544g75a061a6bfc9587e@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Fix when installing on pationless but partionable medium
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
X-List-Received-Date: Sat, 18 Jul 2009 19:00:42 -0000

On Sat, Jul 18, 2009 at 8:42 PM, Robert Millan<rmh@aybabtu.com> wrote:
> On Fri, Jul 17, 2009 at 06:41:59PM +0200, Vladimir 'phcoder' Serbinenko w=
rote:
>> Sometimes a media that can be partioned isn't really partioned. E.g.
>> usb sticks. This is a patch to handle this situation.
>
> But we had a check for this already, is it not working?
>
> =A0if (! dest_dev->disk->has_partitions)
> =A0 =A0{
> =A0 =A0 =A0grub_util_warn ("Attempting to install GRUB to a partitionless=
 disk. =A0This is a BAD idea.");
> =A0 =A0 =A0goto unable_to_embed;
> =A0 =A0}
has_partitions is set by driver and has_partitions is a misnomer and
it should be really can_be_partitioned. As a matter of fact this is
even more problematic since whether has_partition is set or no often
depends whether author know about partitioned media of given kind. I
think this field should be ditched altogether
>
> I'm not sure there's much we can do about this. =A0Using heuristics sound=
s like
> it will make the solution worse than the problem. =A0I don't care much ab=
out
> Microsoft filesystems, but I'd hate to see GRUB fail on a completely sane
> ext3 inside msdos label because it happened to look like FAT in raw disk =
at
> the same time.
The approach proposed by Collin avoids such problems since correct
pc_partition_map is always detected as such. Also if fs is misdetected
as pc_partition_map it's still acessible by it's name (e.g. use (hd0)
even if (hd0,1) is present). With current misdetection problem
grub-setup may embed in internal FS structures corrupting it in the
passage
>
> --
> Robert Millan
>
> =A0The DRM opt-in fallacy: "Your data belongs to us. We will decide when =
(and
> =A0how) you may access your data; but nobody's threatening your freedom: =
we
> =A0still allow you to remove your data and not access it at all."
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

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


