Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WpB33-0001IT-M1
	for mharc-grub-devel@gnu.org; Tue, 27 May 2014 02:39:45 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50201)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <development@efficientek.com>) id 1WpB2x-00019Q-1N
	for grub-devel@gnu.org; Tue, 27 May 2014 02:39:44 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <development@efficientek.com>) id 1WpB2s-0003fJ-09
	for grub-devel@gnu.org; Tue, 27 May 2014 02:39:38 -0400
Received: from mail-oa0-f52.google.com ([209.85.219.52]:44765)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <development@efficientek.com>) id 1WpB2r-0003fE-Rq
	for grub-devel@gnu.org; Tue, 27 May 2014 02:39:33 -0400
Received: by mail-oa0-f52.google.com with SMTP id eb12so8949076oac.25
	for <grub-devel@gnu.org>; Mon, 26 May 2014 23:39:33 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:subject:message-id:in-reply-to
	:references:mime-version:content-type:content-transfer-encoding;
	bh=0RR97UP6pSspc5ogG1tR4dFesXd7OCHdIh014SBx+2M=;
	b=DMMLgV9KBNm74x7yze5f3fypRIb3eHuOwLpgqUVUZMbnq4nh5w+rbzh5UnTms4K2E9
	ifmwqWApcULJ8Xhn6+ibbO+XT2uO/1NpaRNI2gdOWkwZjp3ER5xKGHBuXwNu++2gaP6v
	SLIi1Xs5IXDz/QWwy9EXYEDTwDN32lcNHhuqxRkqPJBBiXxraCvPeq+AKxoOl9pOg8pz
	oRPoF9WpHfcqtnmGONRTAoVK3WiLthfHDnMERzU36HRK2qY2v1233PyROFyJByWrtPPv
	z35gO3OoSMOCR1o/mWvD7KF2oJ+BwywDxH7dGKf+lUrWOqEVuJohIYUdn5ur23OjjB/T
	RoWA==
X-Gm-Message-State: ALoCoQlZVHoZCwhV3o2MKVTmfJZbXXXitVVeFsx1Mrwhgt8eql1zgbZ6T8QB7wijOp9hGXaZttEw
X-Received: by 10.60.54.228 with SMTP id m4mr29829711oep.29.1401172773057;
	Mon, 26 May 2014 23:39:33 -0700 (PDT)
Received: from crass-Ideapad-Z570 (cpe-70-117-77-21.austin.res.rr.com.
	[70.117.77.21])
	by mx.google.com with ESMTPSA id ld8sm26890985obb.9.2014.05.26.23.39.32
	for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=RC4-SHA bits=128/128);
	Mon, 26 May 2014 23:39:32 -0700 (PDT)
Date: Tue, 27 May 2014 01:39:29 -0500
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Subject: Re: [PATCH 2/2] Allow user-defined functions to override builtins.
	[take 2]
Message-ID: <20140527013929.6a85023a@crass-Ideapad-Z570>
In-Reply-To: <CAAZ5spCL2e73g1psb=Cf23ysyaOFBKBT2JPP=n4-gDmkfChh3g@mail.gmail.com>
References: <20140522014412.1919b6b3@crass-Ideapad-Z570>
	<20140522014556.56fb3df7@crass-Ideapad-Z570>
	<CAAZ5spCL2e73g1psb=Cf23ysyaOFBKBT2JPP=n4-gDmkfChh3g@mail.gmail.com>
X-Mailer: Claws Mail 3.9.3 (GTK+ 2.24.20; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.219.52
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
X-List-Received-Date: Tue, 27 May 2014 06:39:44 -0000

I agree that a documentation change would make this patch better.
However, I don't see it as a hack.  Essentially I've made "builtin" a
contruct of the language, rather than a true command.  I don't see the
need to make it a true command.  I see two reasons why you might want
to do that.

1. You want to hook/override the builtin command.  Why should this be
allowed when it should just be running the builtin and nothing else?

2. You want to make builtin a module that you can choose not to load,
so as not to have the builtin functionality.  What's the point?

On Thu, 22 May 2014 15:59:58 +0200
Michel Hermier <michel.hermier@gmail.com> wrote:

> I don't know the code much, but i think your change looks like a hack.
> I fell missing an internal command registration in main.c, a small
> function to handle the command, and an extra parameter in
> grub_script_execute_cmdline to allow/exclude user defined commands so
> that it can be called from builtin, and a change in the documentation
> to advertise about builtin command.
> Cheers
> Le 22 mai 2014 08:46, "Glenn Washburn" <development@efficientek.com> a
> =C3=A9crit :
>=20
> > This is implements the builtin pseudo-command.
> >
> > ---
> >  grub-core/script/execute.c | 25 +++++++++++++++++++++----
> >  1 file changed, 21 insertions(+), 4 deletions(-)
> >
> > diff --git a/grub-core/script/execute.c b/grub-core/script/execute.c
> > index 857f8c6..2dbc17f 100644
> > --- a/grub-core/script/execute.c
> > +++ b/grub-core/script/execute.c
> > @@ -917,6 +917,7 @@ grub_script_execute_cmdline (struct
> > grub_script_cmd *cmd) int argc;
> >    char **args;
> >    int invert;
> > +  int builtin;
> >    struct grub_script_argv argv =3D { 0, 0, 0 };
> >
> >    /* Lookup the command.  */
> > @@ -924,6 +925,7 @@ grub_script_execute_cmdline (struct
> > grub_script_cmd *cmd) return grub_errno;
> >
> >    invert =3D 0;
> > +  builtin =3D 0;
> >    argc =3D argv.argc - 1;
> >    args =3D argv.args + 1;
> >    cmdname =3D argv.args[0];
> > @@ -937,12 +939,27 @@ grub_script_execute_cmdline (struct
> > grub_script_cmd *cmd) }
> >
> >        invert =3D 1;
> > -      argc =3D argv.argc - 2;
> > -      args =3D argv.args + 2;
> > -      cmdname =3D argv.args[1];
> > +      cmdname =3D args[0];
> > +      argc--;
> > +      args++;
> > +    }
> > +  if (grub_strcmp (cmdname, "builtin") =3D=3D 0)
> > +    {
> > +      if (argv.argc < 2 || ! argv.args[1])
> > +       {
> > +         grub_script_argv_free (&argv);
> > +         return grub_error (GRUB_ERR_BAD_ARGUMENT,
> > +                            N_("no command is specified"));
> > +       }
> > +
> > +      builtin =3D 1;
> > +      cmdname =3D args[0];
> > +      argc--;
> > +      args++;
> >      }
> >    /* Allow user functions to override built in commands. */
> > -  func =3D grub_script_function_find (cmdname);
> > +  if (! builtin)
> > +    func =3D grub_script_function_find (cmdname);
> >    if (! func)
> >      {
> >        grub_errno =3D GRUB_ERR_NONE;
> > --
> > 1.8.3.2
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
> >

