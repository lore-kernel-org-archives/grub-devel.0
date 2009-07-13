Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MQTK1-0002oC-J8
	for mharc-grub-devel@gnu.org; Mon, 13 Jul 2009 17:44:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MQTJz-0002m9-8c
	for grub-devel@gnu.org; Mon, 13 Jul 2009 17:44:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MQTJu-0002gt-NE
	for grub-devel@gnu.org; Mon, 13 Jul 2009 17:44:26 -0400
Received: from [199.232.76.173] (port=59362 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MQTJu-0002gm-K9
	for grub-devel@gnu.org; Mon, 13 Jul 2009 17:44:22 -0400
Received: from mail-ew0-f217.google.com ([209.85.219.217]:56010)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MQTJu-00045D-7D
	for grub-devel@gnu.org; Mon, 13 Jul 2009 17:44:22 -0400
Received: by ewy17 with SMTP id 17so3111496ewy.42
	for <grub-devel@gnu.org>; Mon, 13 Jul 2009 14:44:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=ACbXYKJo99qI3lYa0n+NDPvmIldkyd/HEd1ySm8vZhI=;
	b=c7mmY9as3yh0x1muz6LhH0DhvGLAhlCIwhf/DkQ5IQrFPpVmGe/FY/pZzP2CvMf8G0
	BJtTxPx7yeKF5fKk/cdaoPNlX9KUFJesZ2p/bW6doGlesQ3NawvHQ+JUtobnF6QHYLgN
	deoyq/lFbJVksPEewk8J0+W3Ho7wSCqtWW0hs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=CWynbak5ZfpXXqlLG/iDamZC6tvsBXI/gQ2/2iGJAdmxWXxXFXjiBTLiKeE4ZVMoaR
	OGLBti3sYw7CiGt3jSlX0wcb3mq2fvyZU8XXk5I6pT57vvSlCtyWc4dRqc/xFyG0wV6v
	jlhi+hXStN64S0IXK63cDGf/FYvUU0dpo09Xs=
MIME-Version: 1.0
Received: by 10.210.42.13 with SMTP id p13mr5634625ebp.8.1247521460277; Mon, 
	13 Jul 2009 14:44:20 -0700 (PDT)
In-Reply-To: <20090712105104.r3t0ipb5lw0g84o4-cebfxv@webmail.spamcop.net>
References: <20090707135023.GS4727@const.eduroam-ext.univ-nantes.prive>
	<20090710172248.GD17114@thorin>
	<20090710174321.GB5471@const.bordeaux.inria.fr>
	<20090710181346.GB7291@const.famille.thibault.fr>
	<20090712105104.r3t0ipb5lw0g84o4-cebfxv@webmail.spamcop.net>
Date: Mon, 13 Jul 2009 23:44:20 +0200
Message-ID: <d7ead6de0907131444p5c0d9b7apf009631e4c33bc56@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Grub & accessibility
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
X-List-Received-Date: Mon, 13 Jul 2009 21:44:27 -0000

On Sun, Jul 12, 2009 at 4:51 PM, Pavel Roskin<proski@gnu.org> wrote:
> Quoting Samuel Thibault <samuel.thibault@ens-lyon.org>:
>
>> (sorry phcoder for the duplication)
>>
>> Robert Millan, le Fri 10 Jul 2009 19:22:48 +0200, a =E9crit :
>>>
>>> We've made some exceptions, but in general, we'd like to keep the GRUB
>>> codebase made entirely of FSF-copyrighted code, or at least code we
>>> have disclaimers for.
>>>
>>> OTOH, we don't want to discard valuable work that wasn't written
>>> =A0specifically
>>> for GRUB. =A0Perhaps Marco or Okuji will allow an exception for this ca=
se.
>>
>> The thing is that it would be sad to re-implement these drivers, as
>> getting hardware to make sure they work is hard.
>
> One of the main advantages of Free Software is that it allows code sharin=
g.
> =A0For a GNU project to reject accessibility code solely because it's
> copyrighted by others would be a very bad move from the PR perspective. =
=A0I
> can easily imagine stories badmouthing FSF and GPLv3 over the issue.
> =A0Someone or something hurting disabled people is the kind of story
> journalists like.
>
I don't care what journalists talk. They are free to write anything.
But I believe that not integrating accessibility just because the code
can't be protected by FSF would be a collective egoism and would
restrict the freedom of user. I believe the most sane decision here is
to contact the corresponding authors for license and papers. In cases
when we have license but not papers we could put drivers to separate
directory.
> It would still be legal for another entity to take the GRUB code and comb=
ine
> it with the accessibility code, but it would be an unnecessary fork.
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

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


