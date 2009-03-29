Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LnxB5-0002kT-F9
	for mharc-grub-devel@gnu.org; Sun, 29 Mar 2009 11:44:03 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LnxB3-0002jY-Dl
	for grub-devel@gnu.org; Sun, 29 Mar 2009 11:44:01 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LnxAz-0002gw-6u
	for grub-devel@gnu.org; Sun, 29 Mar 2009 11:44:01 -0400
Received: from [199.232.76.173] (port=34581 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LnxAy-0002go-TM
	for grub-devel@gnu.org; Sun, 29 Mar 2009 11:43:56 -0400
Received: from mta-out.inet.fi ([195.156.147.13]:60998 helo=kirsi2.inet.fi)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <chaac@nic.fi>) id 1LnxAy-0003Du-8f
	for grub-devel@gnu.org; Sun, 29 Mar 2009 11:43:56 -0400
Received: from [192.168.1.102] (84.248.105.254) by kirsi2.inet.fi (8.5.014)
	id 49CA1EE500297233 for grub-devel@gnu.org;
	Sun, 29 Mar 2009 18:43:54 +0300
Message-ID: <49CF972E.1090309@nic.fi>
Date: Sun, 29 Mar 2009 18:43:42 +0300
From: =?ISO-8859-1?Q?Vesa_J=E4=E4skel=E4inen?= <chaac@nic.fi>
User-Agent: Thunderbird 2.0.0.21 (Windows/20090302)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <200903291909.56201.okuji@enbug.org>	<200903292155.34578.okuji@enbug.org>
	<49CF763F.2040305@nic.fi> <200903292349.51566.okuji@enbug.org>
In-Reply-To: <200903292349.51566.okuji@enbug.org>
X-Enigmail-Version: 0.95.7
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: Quoted-Printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Split of the normal mode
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
X-List-Received-Date: Sun, 29 Mar 2009 15:44:01 -0000

Yoshinori K. Okuji wrote:
> On Sunday 29 March 2009 22:23:11 Vesa J=E4=E4skel=E4inen wrote:
>> Both of those projects has divided work force dedicated to maintain an=
d
>> drive enhancements to defined goals.
>>
>> Now if we map this to our situation:
>>
>> - We are missing what we want to do (eg. roadmap, feature plan)
>=20
> This is somehow intentional, because I believe that volunteers do only =
what=20
> they want to do anyway. In fact, the TODO list in the wiki has several =
high=20
> priority items, but they have been pending for a long, long time (e.g.=20
> writing a manual).

That item has been in my mind too as people complain that there ain't
one, even the developer one would be useful. But even if there are items
in TODO list, people hesitate what to do about it. Some questions that
could arise: Who do they consult? is my contribution really wanted? Do I
waste my time by doing this? I could be interested in this task, but
there is a "task reservation name" there.

>> So perhaps it would be best to form some kind of organization that
>> defines the goals and then defines responsibilities and backups for
>> components and tries to drive targeting those goals. Those could be li=
ke
>> though like internal maintainers for specific components. It could be
>> like bi-monthly meeting to tackle issues on horizon.
>=20
> So you like formalism. I myself like a loose development model. If you =
have=20
> many active developers, formalism works better, because they start to=20
> conflict and consume most of the time for endless discussions, otherwis=
e.=20
> But, people appear and disappear frequently in GRUB. Do you really thin=
k it=20
> works with GRUB?

Here is another example:

Someone writes a large pile (or even a small change) of code that he/she
would like to get into GRUB. He/she just sends a patch to mailing list
(or to tracker) and feels happy that I have done something now. Even if
there are several developers that could understand the code, they do not
even look at that as it is not within their close interests, or they
might not have time. Or they feel that there is someone else with more
knowledge that should handle this. So no-one really makes any kind of
response as there is no "pressure". Thus time the person has spent doing
something is wasted. This again generates negative publicity...

Another related issue is copyright assignment to FSF that seems to
hinder also some people. But for that we can't really do much.

> Some examples...
>=20
> I am involved with GRUB for 10 years, but I sometimes disappear complet=
ely for=20
> several months. Then, back again.
>=20
> I think Pavel is also working on GRUB for nearly as long as me, but he =
works=20
> from time to time. It looks nearly random to me.

Those scenarios also map to myself.

> Robert seems to be relatively constant these days, but he apparently do=
es not=20
> have time to comment on all patches.
>=20
> So, till now, "Do whatever you want to do when you feel that you want t=
o" has=20
> been the most practical, and legwork has been finished by official=20
> maintainers who have some formal responsibility (actually, official=20
> maintainers have responsibility only for endorsing the GNU philosophy, =
but=20
> they have done more than this).

Right. But if there is no other responsibility for anyone, you cannot
really ask people to follow any kind of design philosophy if there is
no-one watching the progress. If you give free permission to do what
ever you want, then you can pretty much expect that you get what ever
gets there.

I have from time to time though about projects that I have followed,
what has failed those or what could be the problem why there is no real
progress. In my opinion most of those have failed because there is no
real guidance on what to do next. People just do and assume that other
people will do something until they get enough frustrated and make the
necessary change themselves. If this happens, then it certainly does not
feel like fun.

Projects with active leadership/management seem to flourish much better
than on projects that where open sourcing means that here is the code,
do what ever you like with it.

So... to answer your question about formal development, yes, I feel that
it could help here. A bit relaxed model perhaps would be best but there
should always be tasks in horizon that needs to be done. Even some kind
of dependency graph for those could be a good idea to concentrate task
that needs to be done first. If tasks are somewhat defined then it is
easy just to pick one and do that, it also helps on keeping track of the
progress. It needs management but for that I would say that bi-monthly
irc/skype/or whatever meeting would be useful for. Also if there are
some design issues that might need multiple people to decide what to do
(or they might even need a vote or alternative authority override).



