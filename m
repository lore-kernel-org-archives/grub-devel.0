Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NEma8-0002HE-Ga
	for mharc-grub-devel@gnu.org; Sun, 29 Nov 2009 11:25:04 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NEma5-0002GV-Rm
	for grub-devel@gnu.org; Sun, 29 Nov 2009 11:25:01 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NEma4-0002Ev-4G
	for grub-devel@gnu.org; Sun, 29 Nov 2009 11:25:00 -0500
Received: from [199.232.76.173] (port=37752 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NEma3-0002Er-TW
	for grub-devel@gnu.org; Sun, 29 Nov 2009 11:24:59 -0500
Received: from fg-out-1718.google.com ([72.14.220.159]:47014)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <richardvoigt@gmail.com>) id 1NEma3-0006Fn-Jo
	for grub-devel@gnu.org; Sun, 29 Nov 2009 11:24:59 -0500
Received: by fg-out-1718.google.com with SMTP id l26so896066fgb.12
	for <grub-devel@gnu.org>; Sun, 29 Nov 2009 08:24:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=FNBh2IE+iY2j5fchA1rSje43o8rqsRV7r/9OwBFMj08=;
	b=nuDN8qsSWHk+7jZTi3O4bpAXhAGUPhCD2cfIDb7f8DK8zwNb8BdcAY6zY+eSavhUf/
	zCwz0jxxiGDOqC6KW2b6CKJH9R8s95k2lgJw6jiYTrgcqdsgQThGW+VcTJIUcoDwH2Xx
	Msv1FGc16rDjEJdVjxqflzqk9R2YzE2ItSd1s=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=wSuOoYWo80v/yg6k46gJQKdo4gS0/bOlPa0llUp1kJgB52aWE/Ni8smvpKBphvY8hR
	y64VIM1ffFGBTg5flhcESaaIvnosd+mqaJs7eDJWcXN5cQchiG2My34aTTPrTvlv7YqN
	CwflAcjLfWS4fzInhQ+oQCGiwQ1eTGBh2Y30g=
MIME-Version: 1.0
Received: by 10.239.141.162 with SMTP id c34mr325137hba.0.1259511897575; Sun, 
	29 Nov 2009 08:24:57 -0800 (PST)
In-Reply-To: <4B12853E.70001@gmail.com>
References: <4B12853E.70001@gmail.com>
Date: Sun, 29 Nov 2009 10:24:57 -0600
Message-ID: <2e59e6970911290824t7998880fl55e931668c9469@mail.gmail.com>
From: "richardvoigt@gmail.com" <richardvoigt@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Faster glyph lookup by BMP index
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
X-List-Received-Date: Sun, 29 Nov 2009 16:25:02 -0000

Is this table stored in the file or built during font load?  128KiB in
memory is no issue at all on modern systems, 128KiB in a file is
somewhat more troublesome since it won't fit in a boot sector, is a
big chunk of a rescue diskette, and the I/O cost is noticeable.  These
glyphs are stored in sorted order in the file, correct?  May I suggest
that only every Nth index be stored in the file header (where N =3D 16
for example) and the intermediate ones discovered at runtime, in those
subranges containing a character actually used (and the indexes and
character data for those glyphs are then cached in memory)?  This also
means block reads from the file (block length is easily calculated as
the difference of two adjacent indices) instead of extraction of
individual characters, most languages tend to have good locality so
this should also be a win.  Or is the entire font file cached in
memory anyway?

2009/11/29 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> Hello. Basic Multilingual Plane is range of Unicode characters in
> 0-65535 and it contains most of the characters needed by most of the
> languages of the world. By keeping an array with pointers to such
> characters at the cost of 128KiB per font we can almost instantenously
> lookup characters which are likely to be used in grub. Available in
> experimental
>
> --
> Regards
> Vladimir '=CF=86-coder/phcoder' Serbinenko
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>


