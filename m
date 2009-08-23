Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MfM0L-00007B-Ld
	for mharc-grub-devel@gnu.org; Sun, 23 Aug 2009 18:57:41 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MfM0K-00006q-DE
	for grub-devel@gnu.org; Sun, 23 Aug 2009 18:57:40 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MfM0E-00005R-4U
	for grub-devel@gnu.org; Sun, 23 Aug 2009 18:57:39 -0400
Received: from [199.232.76.173] (port=55349 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MfM0E-00005O-1T
	for grub-devel@gnu.org; Sun, 23 Aug 2009 18:57:34 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:34434 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MfM0D-0001ei-F3
	for grub-devel@gnu.org; Sun, 23 Aug 2009 18:57:33 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MfM0B-0001Ju-Oh
	for grub-devel@gnu.org; Mon, 24 Aug 2009 00:57:32 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MfM0B-0006ln-6p
	for grub-devel@gnu.org; Mon, 24 Aug 2009 00:57:31 +0200
Date: Mon, 24 Aug 2009 00:57:31 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090823225731.GE25769@thorin>
References: <20090812153520.GA11691@riva.ucam.org>
	<20090823222745.GA25665@thorin>
	<d7ead6de0908231541m4fd95cf2t4cf80b4d9b83a0c6@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <d7ead6de0908231541m4fd95cf2t4cf80b4d9b83a0c6@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Detect key modifier status in 'sleep --interruptible'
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
X-List-Received-Date: Sun, 23 Aug 2009 22:57:40 -0000

On Mon, Aug 24, 2009 at 12:41:38AM +0200, Vladimir 'phcoder' Serbinenko wrote:
> On Mon, Aug 24, 2009 at 12:27 AM, Robert Millan<rmh@aybabtu.com> wrote:
> > On Wed, Aug 12, 2009 at 04:35:21PM +0100, Colin Watson wrote:
> >> +static int
> >> +grub_at_keyboard_keystatus (void)
> >> +{
> >> +  /* FIXME: I don't know if getting key modifier status is possible without
> >> +   * BIOS help.  */
> >> +  return 0;
> >> +}
> >> +
> >
> > What we do in these cases is leave the function pointer undefined, which
> > means NULL value (and check this in the caller of course).
> >
> > But in at_keyboard it's definitely possible (check how we handle e.g. CTRL
> > or SHIFT keys).
> >
> Exactly what I meant

Oh, I'm sorry, I sometimes miss things.  Anyway, I hope it's clearer now that
I repeated the same thing :-)

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


