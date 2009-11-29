Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NEgCp-0006dW-UG
	for mharc-grub-devel@gnu.org; Sun, 29 Nov 2009 04:36:35 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NEgCn-0006bg-V5
	for grub-devel@gnu.org; Sun, 29 Nov 2009 04:36:34 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NEgCi-0006Vi-8G
	for grub-devel@gnu.org; Sun, 29 Nov 2009 04:36:32 -0500
Received: from [199.232.76.173] (port=43456 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NEgCi-0006Vf-0J
	for grub-devel@gnu.org; Sun, 29 Nov 2009 04:36:28 -0500
Received: from 197.red-80-32-81.staticip.rima-tde.net ([80.32.81.197]:56539
	helo=mail.pina.cat) by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <carles@pina.cat>) id 1NEgCh-0003nm-CN
	for grub-devel@gnu.org; Sun, 29 Nov 2009 04:36:27 -0500
Received: from pinux (82-45-164-87.cable.ubr06.hari.blueyonder.co.uk
	[82.45.164.87])
	by mail.pina.cat (Postfix) with ESMTP id 06A5B288FBA3F
	for <grub-devel@gnu.org>; Sun, 29 Nov 2009 10:36:26 +0100 (CET)
Received: by pinux (Postfix, from userid 1000)
	id 0EE81156B5; Sun, 29 Nov 2009 09:36:33 +0000 (GMT)
Date: Sun, 29 Nov 2009 09:36:33 +0000
From: Carles Pina i Estany <carles@pina.cat>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20091129093632.GA13778@pina.cat>
References: <20091129004950.GA7856@pina.cat>
 <20091129032801.GA2329@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20091129032801.GA2329@thorin>
User-Agent: Mutt/1.5.20 (2009-06-14)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: gettext.c patch: reuse memory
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
X-List-Received-Date: Sun, 29 Nov 2009 09:36:34 -0000


Hello,

On Nov/29/2009, Robert Millan wrote:
> On Sun, Nov 29, 2009 at 12:49:50AM +0000, Carles Pina i Estany wrote:

[...]

> > With the attached patch, gettext module saves in a list the
> > translations.  So if a user asks again for the same translation it
> > returns the same pointer to the already allocated string instead of a
> > new one.

[...]

> How does GNU gettext handle this?  I suspect it could be simpler.

The part of code about is here:
http://cvs.savannah.gnu.org/viewvc/gettext/gettext-runtime/intl/dcigettext.c?revision=1.41&root=gettext&view=markup

(search for the line that contains "Since tfind/tsearch manage a
balanced tree")

I hope that I'm not mistaken: they use a balanced tree to re-use the
translations. Now we are using a list.

> For example, is it practical to allocate a big chunk of memory for the whole
> .mo, then return pointers to it?

I have thought to return a pointer to a const char* that gets reused on
the next _("XX"); (like QByteArray.data() in Qt). But this is not the
standard behaviour of gettext utils and one can have mistakes like:

const char* msg = _("hello %s");
grub_printf(_("Welcome..."));

grub_printf(msg,%user);

Where msg in the grub_printf has been already reused.

We can agree that gettext in Grub behaves in this way and force the
users to copy the strings (Solution B)

If I understood correctly Vladimir in the IRC suggested to translate on
the same char* that it's passed to _( ) (resize if needed), but I don't
like since it's not the standard behaviour and it's by definition a
const char* (for the cases that it's _("hello") , etc.)

In IRC we thought to implement the same behaviour with a hash table but
at the moment this doesn't look necessary at all and too complex for
what we need. But I'm open to keep discussing it.

I suspect that a Grub2 use will handle about 10 or 15 strings in memory.
And more strings if the user uses the Grub console, like maybe 100 or
200. The magnitude of the problem is to have 200 strings in memory that
are or are not being used. I have some functions to debug it, when I
will gettexttize more files I will the exact number.

So, the only thing that I would do is the first behaviour and force the
users the duplicate the strings. If we prefer so tell me and I will
implement it as soon as possible.

-- 
Carles Pina i Estany
	http://pinux.info


