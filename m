Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LgKFw-0001U8-Hb
	for mharc-grub-devel@gnu.org; Sun, 08 Mar 2009 10:45:32 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LgKFu-0001Rq-Nx
	for grub-devel@gnu.org; Sun, 08 Mar 2009 10:45:30 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LgKFs-0001PO-SE
	for grub-devel@gnu.org; Sun, 08 Mar 2009 10:45:30 -0400
Received: from [199.232.76.173] (port=33379 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LgKFs-0001Oz-Iz
	for grub-devel@gnu.org; Sun, 08 Mar 2009 10:45:28 -0400
Received: from ti-out-0910.google.com ([209.85.142.189]:44050)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1LgKFr-0005W9-UM
	for grub-devel@gnu.org; Sun, 08 Mar 2009 10:45:28 -0400
Received: by ti-out-0910.google.com with SMTP id j3so723117tid.10
	for <grub-devel@gnu.org>; Sun, 08 Mar 2009 07:45:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=MC5yu63082UjrGe+gU5Q+KABh2LoKcrMISvbfbL+sJo=;
	b=BWyGDwq9nqORh2WMKdiSSIseVUXa6CGZ6U4PUpegXXmMnd8/Ig25nZ1h+d+pK+R/8+
	dOddL0K40rJIz50awSV3BDFugoz4sC6no2kpG338yGSkhH4RQfhOUD51BiMrlznthLHg
	RcQP8zzz80EWxuZVFNeh/42e8XeurvRlkaL8g=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=nndpJV64VtSCCkL+/IHzqyCxgUpZyUUptRHQZ0tUyBmHv+uLgBrSaqb1nSeavdzPtp
	kHA6Hbr0edPtSdt00TjVzZ2SPRaQALfJdYdusUivf7RgiDLZv05y/UsHVtHaBnkv1AkF
	FiLi3CaxTS2wa3xOgZWeilsldOqq0lQK2uV/s=
MIME-Version: 1.0
Received: by 10.110.11.4 with SMTP id 4mr7355287tik.55.1236523525760; Sun, 08 
	Mar 2009 07:45:25 -0700 (PDT)
In-Reply-To: <20090308130741.GD28707@thorin>
References: <ca0f59980903050940g5d728f04h292f30ab3dbd19c3@mail.gmail.com>
	<20090308130741.GD28707@thorin>
Date: Sun, 8 Mar 2009 22:45:25 +0800
Message-ID: <ca0f59980903080745r2090ba67rc543c70377166985@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Unify rescue and normal commands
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
X-List-Received-Date: Sun, 08 Mar 2009 14:45:31 -0000

On Sun, Mar 8, 2009 at 9:07 PM, Robert Millan <rmh@aybabtu.com> wrote:
> On Fri, Mar 06, 2009 at 01:40:36AM +0800, Bean wrote:
>> Hi,
>>
>> This patch unify the two command set, make them available in both
>> rescue and normal mode.
>
> Could you provide a bit of insight on what we archieve with this? =A0I as=
sume
> the idea is that a number of commands no longer need to drag normal.mod i=
n,
> which is useful for size constrained use cases (which ones do you have in
> mind?).
>
> Is there something else to this? =A0Does normal mode still work the same =
way?

Hi,

Some reason for unify command set:

1, Some of the normal mode function are just duplication, such as set,
unset, insmod, lsmod, rmmod, boot. And loader commands usually have
two sets, the normal mode part just calls the underlying rescue one,
such as _linux and linux, _chain and chain, _bsd and bsd, etc. These
are eliminated with unify commands.

2, It frees command from normal.mod. The basic command is supported in
kernel, and extended commands only needs extcmd.mod. This make it
possible to embedded some useful command in core.img itself.

3, It's also an important step for my planning of splitting the normal
mode. IMO, it'd be nice to have an unify interface in grub2, users get
different function by loading different modules. For example, to get
rescue mode, he uses minicmd + basic command line + basic line parser,
to get normal mode, he uses menu viewer + bash like parser.

--=20
Bean


