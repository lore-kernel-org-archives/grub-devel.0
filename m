Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MTtjh-00030j-QL
	for mharc-grub-devel@gnu.org; Thu, 23 Jul 2009 04:33:09 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MTtje-0002zi-UW
	for grub-devel@gnu.org; Thu, 23 Jul 2009 04:33:06 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MTtja-0002y4-7L
	for grub-devel@gnu.org; Thu, 23 Jul 2009 04:33:06 -0400
Received: from [199.232.76.173] (port=37698 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MTtja-0002y0-2Q
	for grub-devel@gnu.org; Thu, 23 Jul 2009 04:33:02 -0400
Received: from mail-fx0-f209.google.com ([209.85.220.209]:38850)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MTtjZ-0005Di-Kq
	for grub-devel@gnu.org; Thu, 23 Jul 2009 04:33:01 -0400
Received: by fxm5 with SMTP id 5so102687fxm.42
	for <grub-devel@gnu.org>; Thu, 23 Jul 2009 01:33:00 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=h+GpH15C9l99jcdbqtHFHX+Z8Q9cKR6JeCM0DK/TlxM=;
	b=eyfr5SS3SfaBpNnR4MhlwDhrH7cjGts/wYSHCKbVButnqJrFnvBJiinbfUUQsmiWQJ
	ctbC65gCMVGndF2CcOpmBZTi0IAzj6LQy0lXyxDqvUQsXed3ehsT2CADF5W/ofR9NffN
	qfSRb4kk9RV649WSQgBIdIrfi1Y0l5cVlOsL4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=IzIrtXLNuEKLcYEHkM0bvoUabWqfAC2SprVgIhKqB6PB8UqlNqNF1EHMuvGDW6iO2Q
	8urPeLXVAgvJmCU/qqiFr5XMNXBLyOncNQXDeCkiPP3uQtpO3J7MeUdapo6+SAowL8iG
	ySuegqh/xEyUi9OmtQtUyTw3I/+obWtBGQ+Aw=
MIME-Version: 1.0
Received: by 10.204.59.14 with SMTP id j14mr1837285bkh.39.1248337980747; Thu, 
	23 Jul 2009 01:33:00 -0700 (PDT)
In-Reply-To: <20090722004743.22269.56117.stgit@mj.roinet.com>
References: <20090722004743.22269.56117.stgit@mj.roinet.com>
Date: Thu, 23 Jul 2009 10:33:00 +0200
Message-ID: <d7ead6de0907230133r3e91b877je81ae32ada4d6f45@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH 1/3] Don't initialize module before grub_dl_add()
	succeeds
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
X-List-Received-Date: Thu, 23 Jul 2009 08:33:07 -0000

On Wed, Jul 22, 2009 at 2:47 AM, Pavel Roskin<proski@gnu.org> wrote:
> ChangeLog:
>
> =A0 =A0 =A0 =A0* kern/dl.c (grub_dl_load_core): Call grub_dl_call_init() =
only
> =A0 =A0 =A0 =A0after grub_dl_add() succeeds. =A0Set mod->ref_count to 1 l=
ater to
> =A0 =A0 =A0 =A0allow grub_dl_unload() to work.
> =A0 =A0 =A0 =A0Original patch by Joe Auricchio <jauricchio@gmail.com>
Ok with me
> ---
> =A0kern/dl.c | =A0 14 +++++---------
> =A01 files changed, 5 insertions(+), 9 deletions(-)
>
> diff --git a/kern/dl.c b/kern/dl.c
> index 78ebc1e..ebde547 100644
> --- a/kern/dl.c
> +++ b/kern/dl.c
> @@ -539,14 +539,13 @@ grub_dl_load_core (void *addr, grub_size_t size)
> =A0 if (! mod)
> =A0 =A0 return 0;
>
> - =A0mod->ref_count =3D 1;
> -
> =A0 grub_dprintf ("modules", "relocating to %p\n", mod);
> =A0 if (grub_dl_resolve_name (mod, e)
> =A0 =A0 =A0 || grub_dl_resolve_dependencies (mod, e)
> =A0 =A0 =A0 || grub_dl_load_segments (mod, e)
> =A0 =A0 =A0 || grub_dl_resolve_symbols (mod, e)
> - =A0 =A0 =A0|| grub_arch_dl_relocate_symbols (mod, e))
> + =A0 =A0 =A0|| grub_arch_dl_relocate_symbols (mod, e)
> + =A0 =A0 =A0|| grub_dl_add (mod))
> =A0 =A0 {
> =A0 =A0 =A0 mod->fini =3D 0;
> =A0 =A0 =A0 grub_dl_unload (mod);
> @@ -557,13 +556,10 @@ grub_dl_load_core (void *addr, grub_size_t size)
>
> =A0 grub_dprintf ("modules", "module name: %s\n", mod->name);
> =A0 grub_dprintf ("modules", "init function: %p\n", mod->init);
> - =A0grub_dl_call_init (mod);
>
> - =A0if (grub_dl_add (mod))
> - =A0 =A0{
> - =A0 =A0 =A0grub_dl_unload (mod);
> - =A0 =A0 =A0return 0;
> - =A0 =A0}
> + =A0mod->ref_count =3D 1;
> +
> + =A0grub_dl_call_init (mod);
>
> =A0 return mod;
> =A0}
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


