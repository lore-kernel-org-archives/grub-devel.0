Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UrJSN-0005QF-F5
	for mharc-grub-devel@gnu.org; Mon, 24 Jun 2013 22:58:11 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54660)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gregg.drwho8@gmail.com>) id 1UrJSK-0005Q8-7N
	for grub-devel@gnu.org; Mon, 24 Jun 2013 22:58:10 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <gregg.drwho8@gmail.com>) id 1UrJSJ-0004De-56
	for grub-devel@gnu.org; Mon, 24 Jun 2013 22:58:08 -0400
Received: from mail-pa0-x232.google.com ([2607:f8b0:400e:c03::232]:56433)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gregg.drwho8@gmail.com>) id 1UrJSI-0004Cf-UV
	for grub-devel@gnu.org; Mon, 24 Jun 2013 22:58:07 -0400
Received: by mail-pa0-f50.google.com with SMTP id fb1so11980457pad.37
	for <grub-devel@gnu.org>; Mon, 24 Jun 2013 19:58:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=Z04JomBFojPrsqGu07thykZmgDfZghG71x7B58jhCC8=;
	b=Dvb5XEtNTKmzjVBi9r0Z8xm4Rzd4hZpFwpnMEDJHteoO9xLOuEQpz9Bpz4DzcmDZ31
	50+ue1QR0LM2PxkbnVtt6ooBlIHJVL+/lMs+sGLFVJpf+wp0Un04tXvX5nHg6aDdgX+/
	PGTvnRevPwRikunSWvO7e+mCUiBqPC69fzkbNEOvMmzEuE7Y8dNMKSKnJ9j4WsZP1Yoo
	BiAXRUeOD+FJw/5y30+4REWcO1ArE8fM8E6fWs3JWk1oL4WC+wO6adqFCqKwZhjG+016
	aaU3llPy/dS/nT63sUz+zoG1P6QrwpR6Ev8AbNKpx3SQkV5tlvpy1e6H+8gcixmqNPXZ
	qFtQ==
MIME-Version: 1.0
X-Received: by 10.68.240.72 with SMTP id vy8mr25875219pbc.161.1372129085439;
	Mon, 24 Jun 2013 19:58:05 -0700 (PDT)
Received: by 10.68.110.67 with HTTP; Mon, 24 Jun 2013 19:58:05 -0700 (PDT)
In-Reply-To: <51C9065E.1090102@gmail.com>
References: <1371924016.6521.24.camel@mattotaupa> <51C61C84.8000901@gmail.com>
	<51C81EF9.1020608@peda.net> <51C9065E.1090102@gmail.com>
Date: Mon, 24 Jun 2013 22:58:05 -0400
Message-ID: <CAC5iaNHFaN6KH5D7kFyf-U+DvcX=9ajyJbb5wkp87DYLZPQspw@mail.gmail.com>
Subject: Re: [RFC] Moving from Bazaar (bzr) to git
From: Gregg Levine <gregg.drwho8@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400e:c03::232
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 25 Jun 2013 02:58:10 -0000

On Mon, Jun 24, 2013 at 10:54 PM, Vladimir '=F6-coder/phcoder'
Serbinenko <phcoder@gmail.com> wrote:
> On 24.06.2013 12:27, Mikko Rantalainen wrote:
>>
>> Bruce Dubbs, 2013-06-23 00:52 (Europe/Helsinki):
>>>
>>> Paul Menzel wrote:
>>>>
>>>> this is *not* the start of a flame war about what VCS is the best.
>>>>
>>>> Hopefully everyone will agree, that git is the most popular one in the
>>>> FOSS world (Linux, freedesktop.org, GNOME, KDE, ...) and a lot of peop=
le
>>>> are now familiar with the basic git commands. So using Bazaar is one
>>>> more thing to deal with for new contributors before making a
>>>> contribution to GRUB. (I know there is git-bzr-ng, but it is still one
>>>> more step.)
>>>
>>>
>>> Personally, I prefer subversion, but I'm not a GRUB developer.  The
>>> choice of version control can be similar emacs/vi or Bourne Shell/C
>>> Shell, so it really should be the choice of the primary developers.
>>
>>
>> I disagree. The choice of version control means a lot more than working
>> environment of a single developer (primary developer or not) because
>> that is the medium for sharing the source code. Even Linus himself uses
>> git over patches from email, even though the latter method is not bad
>> either for a single patch.
>>
>> Once you master even a single DVCS system (e.g. Git, Mercurial, Bazaar),
>> the limitations caused by subversion or any other centralized version
>> control system start to look much greater than before.
>>
>> I'd suggest trying to apply the workflow used by git development for
>> grub, too.
>>
>> Make sure to have a mirror at github.com and if you don't want to use
>> github's issue tracker, put a big disclaimer about that in github. As
>> far as I know, you cannot disable public issue tracker in github
>> repository's settings.
>>
> Moving away from savannah is out of the question. Savannah is official pl=
ace
> for GNU projects and as such we'll stay at savannah.
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

Hello!
I agree. Moving away from hosting there is not an option. But what
about the decision concerning BZR?

-----
Gregg C Levine gregg.drwho8@gmail.com
"This signature fought the Time Wars, time and again."

