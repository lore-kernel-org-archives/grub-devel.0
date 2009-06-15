Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MGLII-0002gF-3u
	for mharc-grub-devel@gnu.org; Mon, 15 Jun 2009 19:08:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MGLIF-0002dU-Tl
	for grub-devel@gnu.org; Mon, 15 Jun 2009 19:08:47 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MGLIB-0002ac-F0
	for grub-devel@gnu.org; Mon, 15 Jun 2009 19:08:47 -0400
Received: from [199.232.76.173] (port=41122 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MGLIB-0002aZ-B8
	for grub-devel@gnu.org; Mon, 15 Jun 2009 19:08:43 -0400
Received: from mail-fx0-f216.google.com ([209.85.220.216]:41943)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MGLIA-0007uQ-SU
	for grub-devel@gnu.org; Mon, 15 Jun 2009 19:08:43 -0400
Received: by fxm12 with SMTP id 12so1870734fxm.42
	for <grub-devel@gnu.org>; Mon, 15 Jun 2009 16:08:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=AKTqJ8TQJIBDp7ebbii68jpls5Ef6qBBSfHOL8AcuRU=;
	b=IHqBAGo0KClUmYjlm5sJVN56BL3uDuqvxs94SWoGLhl5uy+qfjSpfLa8htwvDWHBRC
	DOQSHGsqZPjiCv2UqOOfL12hKQvxPYdL0ClP50SITJYfDhT+2OsPfAMV7J38OZrumFSW
	wfH5nTFR8+ZMaFD7M5fWCHpZJC44gFUUDR5SU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=Qc64bHCDVlkk3JNCJTJ12eOkKu+3vBVp39psh29ssPSPvVnKke0H82SZhN4eO0C9cc
	j4oX9wEOX6KsXdQKPocixJ5r/CEohP5JwWc8AQ8oI7KDVPhLSidhyPrTo742PYbd00Jp
	kGgotHhzLmADjaklnNBHH5EdFuJXg+YId9+qM=
MIME-Version: 1.0
Received: by 10.204.77.67 with SMTP id f3mr7553628bkk.75.1245107322069; Mon, 
	15 Jun 2009 16:08:42 -0700 (PDT)
In-Reply-To: <1245106878.10970.57.camel@mj>
References: <d7ead6de0906150821ge79f882j59abdcb04a311a1f@mail.gmail.com>
	<1245106878.10970.57.camel@mj>
Date: Tue, 16 Jun 2009 01:08:42 +0200
Message-ID: <d7ead6de0906151608n41957762lb924263839005121@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [WIP PATCH 2/2] SDL support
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
X-List-Received-Date: Mon, 15 Jun 2009 23:08:48 -0000

On Tue, Jun 16, 2009 at 1:01 AM, Pavel Roskin<proski@gnu.org> wrote:
> On Mon, 2009-06-15 at 17:21 +0200, Vladimir 'phcoder' Serbinenko wrote:
>> Hello here I have a preliminary SDL support. With this WIP patch you
>> have to add LD_FLAGS=3D-lSDL to configure command. Another two problems
>> are that window is never repainted and input still has to go to
>> terminal window
>> This will of course be fixed in the next patch just that I knew that
>> debugging video in grub-emu could help Collin with gfxmenu I release
>> this early.
>
> I like the idea, as it makes grub-emu more useful for debugging.
>
The idea is not mine but Collin D Bennett's. When we spoke about
debugging memory leaks and valgrind he suggested using SDL for
creating a video frontend based on SDL
I like SDL because it basically similar to common gfx card
architecture with framebuffer which pushed me to split framebuffer out
of vbe.mod. This mode should allow a relativily easy creation of
drivers for new video cards
>> @Pavel Roskin: could I perhaps create a personal named branch(es) in
>> your git mirror so that I could expose my works as they progress?
>
> I believe it's better to publish your work elsewhere. =A0There is no
> access control in git within a repository, and I don't want to take any
> risk that the mirror is accidentally replaced with a branch with
> experimental patches.
>
> You can create a separate repository on repo.or.cz o on another site.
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


