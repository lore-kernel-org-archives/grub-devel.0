Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1J0oJS-0008Lf-Tu
	for mharc-grub-devel@gnu.org; Fri, 07 Dec 2007 20:17:02 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1J0oJR-0008LT-56
	for grub-devel@gnu.org; Fri, 07 Dec 2007 20:17:01 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1J0oJP-0008Kn-2t
	for grub-devel@gnu.org; Fri, 07 Dec 2007 20:16:59 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1J0oJO-0008Kk-SJ
	for grub-devel@gnu.org; Fri, 07 Dec 2007 20:16:58 -0500
Received: from spiffy.freedom.ind.br ([201.35.65.91] helo=freedom.ind.br)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <otavio@freedom.ind.br>) id 1J0oJO-0004gN-5w
	for grub-devel@gnu.org; Fri, 07 Dec 2007 20:16:58 -0500
Received: from freedom.ind.br (localhost [127.0.0.1])
	by freedom.ind.br (Postfix) with ESMTP id 4327B1320B6
	for <grub-devel@gnu.org>; Fri,  7 Dec 2007 23:16:51 -0200 (BRST)
Received: from lab.ossystems.com.br (localhost [127.0.0.1])
	by freedom.ind.br (Postfix) with SMTP id 11F9FC6A79
	for <grub-devel@gnu.org>; Fri,  7 Dec 2007 23:16:51 -0200 (BRST)
Received: from 201.40.162.47 ([201.40.162.47] helo=lab.ossystems.com.br) by
	mail.freedom.ind.br; 7 Dec 2007 23:16:50 -0200
Received: (nullmailer pid 20540 invoked by uid 1000);
	Sat, 08 Dec 2007 01:16:53 -0000
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <1196963148.15804.44.camel@dv>
	<87mysnwvgn.fsf@lab.ossystems.com.br> <4758A4EA.4070109@casema.nl>
	<4759E011.9040104@nic.fi>
From: Otavio Salvador <otavio@debian.org>
Organization: O.S. Systems Ltda.
X-URL: http://www.debian.org/~otavio/
X-Attribution: O.S.
Date: Fri, 07 Dec 2007 23:16:53 -0200
In-Reply-To: <4759E011.9040104@nic.fi> ("Vesa =?utf-8?B?SsOkw6Rza2Vsw6Rp?=
	=?utf-8?B?bmVuIidz?= message of "Sat\, 08 Dec 2007 02\:06\:41 +0200")
Message-ID: <871w9yq92y.fsf@lab.ossystems.com.br>
User-Agent: Gnus/5.11 (Gnus v5.11) Emacs/22.0.95 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: Switching to git?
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
X-List-Received-Date: Sat, 08 Dec 2007 01:17:01 -0000

Vesa J=C3=A4=C3=A4skel=C3=A4inen <chaac@nic.fi> writes:

> willem wrote:
>> Otavio Salvador wrote:
>>> Pavel Roskin <proski@gnu.org> writes:
>>>> Other GNU projects have switched to git.  Savannah supports git.  The
>>>> list of the GNU projects using git is pretty impressive:
>>>> http://git.sv.gnu.org/gitweb/
>>>>
>>>> I think GNU GRUB would be a welcome addition.
>>>
>>> +1. I brought this up to discussion some time ago here but hadn't much
>>> feedback. I hope we can move forward this time :-D
>>>=20=20=20
>> I did look at git.
>> I agree , git is better than svn.
>
> Git indeed has some nice features, but why I would hesitate its usage is
> that it does not integrate well with some IDE's like Eclipse. I know
> there has been some plugin (dead now?), but that is not ready for
> mainstream use. Where as CVS and SVN works nicely. If I am not mistaken,
> git is quite platform dependant... at least last time I looked at it, it
> was coded like it.
>
> That being said... I am not too strongly against switching to it.

That's why GIT has git-cvsserver so you can use plain CVS tools to
commit in a GIT repository. ;-)

--=20
        O T A V I O    S A L V A D O R
---------------------------------------------
 E-mail: otavio@debian.org      UIN: 5906116
 GNU/Linux User: 239058     GPG ID: 49A5F855
 Home Page: http://otavio.ossystems.com.br
---------------------------------------------
"Microsoft sells you Windows ... Linux gives
 you the whole house."


