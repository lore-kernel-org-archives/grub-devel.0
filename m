Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N91uo-0002Fr-PY
	for mharc-grub-devel@gnu.org; Fri, 13 Nov 2009 14:34:38 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N91um-0002E9-VP
	for grub-devel@gnu.org; Fri, 13 Nov 2009 14:34:37 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N91uh-000291-M9
	for grub-devel@gnu.org; Fri, 13 Nov 2009 14:34:36 -0500
Received: from [199.232.76.173] (port=44415 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N91uh-00028q-DM
	for grub-devel@gnu.org; Fri, 13 Nov 2009 14:34:31 -0500
Received: from mail-iw0-f174.google.com ([209.85.223.174]:47538)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1N91uh-0001sD-5A
	for grub-devel@gnu.org; Fri, 13 Nov 2009 14:34:31 -0500
Received: by iwn4 with SMTP id 4so2719313iwn.14
	for <grub-devel@gnu.org>; Fri, 13 Nov 2009 11:34:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=ekTtjumxc7TzRa05/ywnIG+oiqFOOMxIHYifflThjKI=;
	b=xLZjJZtpIrOqyrMxhdk0ZyGDLxT7B4pvaDVakfz3wojjjJoJ7btu1Z7A1TPJ0NGBGP
	g0i66VeIa7c/6D54YgX/qTWc3g3XrIV1QKNtCjlpzauDLIavDFXY9P1wQYgEWE/4RCKS
	3Wxtz3rozSeWoXSSuTHw8xCo1r+6k2ZkwsVxo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=lh150rQGEpQvrMkuTK+zB4+qPrT4e/86apxxwDg/z9A8O59FTlHZmVx7V+xSY/hPAC
	xsonlFiBPCQT8oLxAC5H69Se+lDHELH2dCqwR+4GB2Qcll3DdkG7yxyps5vt1SApxtGG
	Po9+75pfjbsWbtPP3PFWW4TK8ya6UsXqHFE5c=
MIME-Version: 1.0
Received: by 10.231.120.136 with SMTP id d8mr889295ibr.14.1258140867462; Fri, 
	13 Nov 2009 11:34:27 -0800 (PST)
In-Reply-To: <20091113190629.GA7123@thorin>
References: <e763acc10911101938h131a1a0p7e4a9714e6d8d511@mail.gmail.com>
	<20091112103856.GA27359@thorin>
	<e763acc10911130008u42bf8c08wb39a5967af34e4ee@mail.gmail.com>
	<4AFD48DA.2050903@gmail.com>
	<e763acc10911130734vdf74ce3l2f604ce35e8b842a@mail.gmail.com>
	<ca0f59980911131012i139fd72bs11fc15a6fc261683@mail.gmail.com>
	<20091113190629.GA7123@thorin>
Date: Sat, 14 Nov 2009 03:34:27 +0800
Message-ID: <ca0f59980911131134x4ff1d1a4qb625d8431afc428c@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Roadmap for LUA support in GRUB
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
X-List-Received-Date: Fri, 13 Nov 2009 19:34:37 -0000

On Sat, Nov 14, 2009 at 3:06 AM, Robert Millan <rmh@aybabtu.com> wrote:
> On Sat, Nov 14, 2009 at 02:12:38AM +0800, Bean wrote:
>>
>> But no worry, I've created a fork project BURG that contains some
>> brand-new features, the LUA engine will be added back soon.
>
> Does that make it any easier than maintaining LUA in grub-extras?
>
> When moving it there, I made it clear [1] that anyone who wishes to work
> on LUA is welcome to use the grub-extras repository for that purpose [1].
>
> I expected a reply from you, but there was none.
>
> [1] http://lists.gnu.org/archive/html/grub-devel/2009-09/msg00424.html

Hi,

As I see it, one problem of grub-extra is that it can't be compiled
separately, so user have to setup an environment to build it, which is
not straightforward. And as they have two revision system, this make
it difficult to track previous bug. For example, it's hard to tell
which revision of grub-extra can compile with which main stream
revision. And it's also the question of confidence, I don't see anyone
claim responsibility for grub-extra, it' more like a garbage dump to
me. It's hard to convince others to send patches on something that's
not actively maintained.

-- 
Bean

My repository: https://launchpad.net/burg
Document: https://help.ubuntu.com/community/Burg


