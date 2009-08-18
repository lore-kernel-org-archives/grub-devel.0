Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MdT9R-00074r-7y
	for mharc-grub-devel@gnu.org; Tue, 18 Aug 2009 14:11:17 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MdT9P-000740-Dt
	for grub-devel@gnu.org; Tue, 18 Aug 2009 14:11:15 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MdT9L-00072N-P5
	for grub-devel@gnu.org; Tue, 18 Aug 2009 14:11:15 -0400
Received: from [199.232.76.173] (port=38197 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MdT9L-00072G-Fq
	for grub-devel@gnu.org; Tue, 18 Aug 2009 14:11:11 -0400
Received: from mail-fx0-f219.google.com ([209.85.220.219]:36379)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MdT9L-0001Iq-1K
	for grub-devel@gnu.org; Tue, 18 Aug 2009 14:11:11 -0400
Received: by fxm19 with SMTP id 19so3181732fxm.2
	for <grub-devel@gnu.org>; Tue, 18 Aug 2009 11:11:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=KWoFkWflnhVVptd/xqsHYht77wYa3oG7DoxW73X/O+M=;
	b=ip7j7owl+RCEHHyjx3TBI6cLYIT3yuyIF6Eebjvb+rY/UWLVl0JMn/enQIVDbeJMUD
	pNI5ilw43wPPIoG0XuZv0UnZPrl4fUTcUQdIIgVhVR41nrrmek9AJG+CLhUa89r5XNFB
	u7n1QHuZ5Hfsb+FXISE6v9fxfFJPuBRJkqrn4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=Nc3wOK2/0kuC0fi6zwVwZldtbtZ/zElw5RGqThxwezZ1GdGyt3gj0VZqcfdM2QMhb+
	T8LlsCFZf6DBlyqcxqOCRjVxykUIc0bL5UReVxRoVnvJVjqM4kAFrpCK3iMnSTBcRpOG
	WZGPA4KKUNlx4gbbQ0MtYHAAQNaDZuDpmPo8k=
MIME-Version: 1.0
Received: by 10.204.148.76 with SMTP id o12mr3996462bkv.147.1250619070081; 
	Tue, 18 Aug 2009 11:11:10 -0700 (PDT)
In-Reply-To: <20090818175751.GA8971@thorin>
References: <20090818175751.GA8971@thorin>
Date: Tue, 18 Aug 2009 20:11:10 +0200
Message-ID: <d7ead6de0908181111x4101994bl8b07f65cf8857e4a@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: pc.mod -> part_msdos.mod (etc)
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
X-List-Received-Date: Tue, 18 Aug 2009 18:11:15 -0000

On Tue, Aug 18, 2009 at 7:57 PM, Robert Millan<rmh@aybabtu.com> wrote:
>
> Hi,
>
> As was discussed in http://www.mail-archive.com/grub-devel@gnu.org/msg062=
10.html
> I intend to prefix all partmap modules with "part_" and rename "pc" to
> "part_msdos".
>
> If anyone has an objection, please say it now.
size paranoia: does it increase core size? By how much?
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


