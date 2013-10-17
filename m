Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VWrvU-00066E-Ly
	for mharc-grub-devel@gnu.org; Thu, 17 Oct 2013 14:04:00 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47967)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1VWrvL-00064u-Vy
	for grub-devel@gnu.org; Thu, 17 Oct 2013 14:03:58 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1VWrvE-0007Qf-TP
	for grub-devel@gnu.org; Thu, 17 Oct 2013 14:03:51 -0400
Received: from mail-ie0-x231.google.com ([2607:f8b0:4001:c03::231]:59684)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1VWrvE-0007Q4-HM
	for grub-devel@gnu.org; Thu, 17 Oct 2013 14:03:44 -0400
Received: by mail-ie0-f177.google.com with SMTP id e14so4557635iej.36
	for <grub-devel@gnu.org>; Thu, 17 Oct 2013 11:03:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=u1VairMUroU5VGmnZdMOOobDP7Jbnil8Eq5dyQUgoFs=;
	b=NUDG0we0rZ+ue0rRciQ5CYC87SdpD1oqaffzPgw20zA+Rpxdg7VR5er3+7qPKaCUDR
	Dc2NegBYRxbctcCsgzHj987eoMQflC1oQibIUD0KL6kIT+1WNYw1K3G6kmF5sSn0422r
	bUsfKKNyy8CCrgXDuqfZzxEB8d5WS+InA4DW1mUCC2fvf7LLoKvG+oWFOuKBVCfFErgu
	z0xr2IgyQod+KvlYXhZB7n5bTnv5aaLOF7k1cwyetJUyEgyhS3X44+w3e3CDgorosRm/
	re2Y5OcLZJOl8wiC0OGgLlzsq2YBkorRoIpnvE9oOEdkkoeoOv36NRaQuPpEuU+RJbh+
	FbVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc:content-type;
	bh=u1VairMUroU5VGmnZdMOOobDP7Jbnil8Eq5dyQUgoFs=;
	b=j62QZnFtNGY6bViF6FYbG7cUW9FhbyQcKAnib8bNsLtTPuBHBOsj4Y8xV8ClLq1GLe
	Z31GZB2crn/6JVRlyiz976xQu5mDettfX2gD5ptuW5/00FTCNrh9fxiGKCCQWqyHX3CJ
	RbKJqpNYCNMhR+tN3pvhTo5LaQ7jyfWkT3wQ84Yzp5NjkWzFl3WFYcF7ohceuNxSQYy9
	qWolwK+TKNB/cHXTmFA/Mzeh3F7j0oKcIoupO5Iu8XrbRnCWnsR62GCNCOy0EPFkBrQB
	ReV7O7rDDqB/s/aCZ3fijqpj6P3z26tHkGyz1d1WuzFEgJ4xfqVxDo0rP2ATQ8GlDFEF
	jluA==
X-Gm-Message-State: ALoCoQl7SB4Gz/C1ct0ImZRYWSflWYlO3wFZslIpR+MJxWCfEv7hAMoIBuTbPNmulqtnC+tGuQXEVOLBDtYQbqRrELy8RAKEjTYvIgLc2hVSSyrH/X3XpK3YCYEAyQbz6259bwRBQieTF1Jg0Q9s3hJYrsjcDznGHcShXqwnNReKqZy9bMk+JgCRvtpFdoenOgPoyu6ZKZ7d
MIME-Version: 1.0
X-Received: by 10.43.49.8 with SMTP id uy8mr1114863icb.73.1382033023066; Thu,
	17 Oct 2013 11:03:43 -0700 (PDT)
Received: by 10.64.232.9 with HTTP; Thu, 17 Oct 2013 11:03:42 -0700 (PDT)
In-Reply-To: <20130929132921.4b0d9a76@opensuse.site>
References: <1380301237-19071-1-git-send-email-jonmccune@google.com>
	<20130929132921.4b0d9a76@opensuse.site>
Date: Thu, 17 Oct 2013 11:03:42 -0700
Message-ID: <CADtfRCVgUFWkTLnr7fXczvZZk5a5+Oi-rf==v+7-TRXmJhydkQ@mail.gmail.com>
Subject: Re: [PATCH v0] Additional security-relevant documentation
From: Jonathan McCune <jonmccune@google.com>
To: Andrey Borzenkov <arvidjaar@gmail.com>
Content-Type: multipart/alternative; boundary=bcaec52994ef68829f04e8f3a389
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4001:c03::231
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Thu, 17 Oct 2013 18:03:58 -0000

--bcaec52994ef68829f04e8f3a389
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hi,

On Sun, Sep 29, 2013 at 2:29 AM, Andrey Borzenkov <arvidjaar@gmail.com>wrot=
e:

> Oh, I just really meant document new option to load_env. But thank you
> for the efforts!
>

I originally sent a version of this with my first attempt at a patch for
loadenv.c.  I figured since I invested the effort to understand these
mechanisms I could give back.  Plus, the places where I was wrong may be
areas to improve things. :-)

Also, phcoder has since accepted a variant of this documentation patch that
he edited himself to remove the errors regarding public key loading being
signature checked.  However, I like some of your suggestions, so please
find below a response on each of them.  I will send the corresponding (now
smaller) PATCHv1 shortly.


>
> =D0=92 Fri, 27 Sep 2013 10:00:37 -0700
> Jon McCune <jonmccune@google.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>
> >  * Security::                    Authentication and authorisation
> > +* Security and signatures::     Verifying digital signatures in GRUB
>
> I think it should in subsection. Top level Security which includes
> subsections Authentication and authorization (current Security) and
> Signature verification. There are possibly more topics in the future
> and it will unclutter top level menu.
>

Sounds good. Done.


>
> >  @menu
> >  * biosnum::
> > +* check_signatures::
> >  * chosen::
> >  * color_highlight::
> >  * color_normal::
> > @@ -2809,6 +2811,27 @@ For an alternative approach which also changes
> BIOS drive mappings for the
> >  chain-loaded system, @pxref{drivemap}.
> >
> >
> > +@node check_signatures
> > +@subsection check_signatures
> > +
> > +This variable controls whether GRUB enforces digital signature
> > +validation (@pxref{Security and signatures}) on all loaded files.  If
> > +@code{check_signatures=3Denforce},
>
> That looks and sounds strange (to me at least) - how would you pronounce
> this sentence? "If set to @samp{enforce}" looks enough, it is in
> the description of variable so context in unambiguous.
>

I read it as "if check_signatures equals enforce", but your suggestion
conveys the same meaning and is also clear to me.  Done.


>
> > +@file{core.img} to load another file @file{foo} (e.g., a loadable
> > +module, a configuration file, or a Linux kernel) implicitly invokes
> > +@code{verify_detached foo foo.sig} (@pxref{verify_detached}).
> > +@code{foo.sig} must contain a valid digital signature over the
> > +contents of @code{foo}, which can be verified with a public key
> > +currently trusted by GRUB (@pxref{list_trusted}, @pxref{trust}, and
> > +@pxref{distrust}).  If validation fails, then file @file{foo} cannot
> > +be opened.  This failure may halt or otherwise impact the boot
> > +process.  An initial trusted public key can be embedded within the
> > +GRUB @file{core.img} using the @code{--pubkey} option to
> > +@command{grub-mkimage} (@pxref{Invoking grub-install}).  Presently it
> > +is necessary to write a custom wrapper around @command{grub-mkimage}
> > +using the @code{--grub-mkimage} flag to @command{grub-install}.
> > +
>
> I have a feeling that all this does not belong here, but in Signature
> verification section.
>

Done, with appropriate cross-references.


>
> > +
> >  @node chosen
> >  @subsection chosen
> >
> > @@ -3458,6 +3481,7 @@ you forget a command, you can run the command
> @command{help}
> >  * cryptomount::                 Mount a crypto device
> >  * date::                        Display or set current date and time
> >  * devicetree::                  Load a device tree blob
> > +* distrust::                    Remove a pubkey from trusted keys
>
> May be it's better start new section Security related commands.
> Commands are already indexed, so there is no need to have one long
> list. Grouping them by functions makes it easier to browse.
>

I did not do this yet.  I'm open to the idea, but don't currently feel
comfortable enough with the disk-encryption commands to ensure I don't
introduce problems.


>
> >
> > +@node distrust
> > +@subsection distrust
> > +
> > +@deffn Command distrust pubkey_id
> > +Remove public key @var{pubkey_id} from GRUB's keyring of trusted keys.
>
> I was not able to do it. It is absolutely unclear which part of
> list_trusted output should be used as input to this command. If you
> know how it works, please document it with examples.
>

Done.  (You use the last 8 hexadecimal digits all concatenated together...
it's the same as the output of gpg --fingerprint.)


>
> > +These keys are used to validate signatures when
> > +@code{check_signatures=3Denforce} (@pxref{check_signatures}), and by s=
ome
> > +invocations of @command{verify_detached} (@pxref{verify_detached}).
> > +@xref{Security and signatures} for more information.
> > +@end deffn
> >
>
> Is it necessary to repeat the same over and over again in every command
> description. Reference to section where they are described seems to be
> enough.
>

Tried to trim it down and use cross-references instead.


> >
> > +@node list_trusted
> > +@subsection list_trusted
> > +
> > +@deffn Command list_trusted
> > +List all public keys trusted by GRUB for validating signatures.
>
> Please document what is actually output (fingerprint) and how it can be
> used in distrust to forget the key.
>

Done.


>
> >                                                                 These
> > +public keys are used implicitly when environment variable
> > +@code{check_signatures=3Denforce} (@pxref{check_signatures}), and by s=
ome
> > +invocations of @command{verify_detached}.  @xref{Security and
> > +signatures} for more information.
> > +@end deffn
> >
>
> repetition?
>

Agree. Dropped.


>
> >  @node load_env
> >  @subsection load_env
> >
> > -@deffn Command load_env [@option{-f} file]
> > +@deffn Command load_env [@option{-f} file] [@option{-s}]
> [whitelisted_variable_name] @dots{}
>
> I think it is better to document long options. They make scripts also
> more readable.
>

Agree. Done.


>
> > +@node trust
> > +@subsection trust
> > +
> > +@deffn Command trust pubkey_file
> > +Read public key from @var{pubkey_file} and add it to GRUB's internal
> > +list of trusted public keys.  These keys are used to validate digital
> > +signatures when @code{check_signatures=3Denforce}.
>
> When @var{check_signatures} is set to @samp{enforce}.
>

Done.  Note that I did not use @var{}.  The texinfo documentation suggests
that @var is for "metasyntactic" variables.  I.e., it is appropriate for
values that the user replaces, like pubkey_file, but not for explicit
names, like check_signatures.  Whether @samp{} is more appropriate than
@code{} I cannot say.  I did check the generated html, pdf, and info
results, and these values look to be formatted correctly to me.


>
> >                                                   Note that if
> > +@code{check_signatures=3Denforce} when this command is run, then
> > +@var{pubkey_file} must itself be signed
>
> Really? Code explicitly disables all filters (including signature
> verification) and quick test allows me to trust key without having
> valid trusted key. I do not know if this is intentional.
>

You are right.  I was mistaken about this functionality when I first wrote
this documentation (at the time I did not understand the disable_...()
calls).  As I was not the author, I cannot say whether this behavior is
intentional or not.  If it is not intentional, then that is a bug, and
should probably be resolved independently from this documentation patch.
 (My personal opinion is that it is indeed a bug, and only disabling the
compression filters would be more appropriate. Perhaps I will start another
thread to discuss.)  Corrected the documentation to reflect the current
functionality.


>
> >                                           such that an already-loaded
> > +public key (@pxref{list_trusted}) can validate that signature.  A
> > +public key hierarchy can thus be constructed.
> > +@xref{Security and signatures} for more information.
> > +@end deffn
> > +
> >
> >  @node unset
> >  @subsection unset
> > @@ -4640,6 +4736,25 @@ only on PC BIOS platforms.
> >  @end ignore
> >
> >
> > +@node verify_detached
> > +@subsection verify_detached
> > +
> > +@deffn Command verify_detached file signature_file [pubkey_file]
> > +Verifies a GPG-style detached signature, where the signed file is
> > +@var{file}, and the signature itself is in file @var{signature_file}.
> > +Optionally, a specific public key to use can be specified using
> > +@var{pubkey_file}.  Otherwise, public keys from GRUB's trusted keys
> > +(@pxref{list_trusted}, @pxref{trust}, and @pxref{distrust}) are
> > +tried.  Note that, when @code{check_signatures=3Denforce}, an explicit=
ly
> > +identified @var{pubkey_file} must itself be signed by an
> > +already-trusted key.
>
> Same. Not tested, but code explicitly disables all filters when reading
> all three files.
>

You are right.  Corrected.


>
> > +@node Security and signatures
> > +@chapter Security considerations when using digital signatures
> > +
> > +GRUB's @file{core.img} can optionally provide enforcement that all
> > +files subsequently read from disk are covered by a valid digital
> > +signature.  This includes GRUB configuration files, the GRUB
> > +environment block, GRUB loadable modules and their dependency files,
> > +and loaded operating system files such as a Linux kernel.
>
> theme files, font files and whatever else including arguments to hash
> checks. Really, "all" means "all", there is no need to explicitly list
> what it comprises.
>

All does not mean arguments to verify_detached if a public key file is
explicitly listed, or arguments to trust.  It is probably better to
explicitly mention these two exceptions.  Done.


>
> >                                                             This
> > +document does @strong{not} cover how to ensure that your platform's
> > +firmware (e.g., GNU Coreboot or UEFI Secure Boot) validates
> > +@file{core.img}.
> > +
> > +GRUB uses GPG-style detached signatures (meaning that a file
> > +@file{foo.sig} will be produced when file @file{foo} is signed), and
> > +currently supports the DSA signing algorithm.  Both 2048-bit and
> > +3072-bit keys are supported. A signing key can be generated as
> > +follows:
> > +
> > +@example
> > +gpg --gen-key
> > +@end example
> > +
>
> I think path to keyring is needed here to make it obvious you can have
> more than one.
>

I don't want to get too tangled up in also documenting gpg.  I'm not
opposed to this, but prefer to consider it out of scope for the current
patch.


>
> > +The corresponding public key must be embedded in @file{core.img} when
> > +executing the @command{grub-mkimage} command (typically as part of
> > +@command{grub-install}, @pxref{Invoking grub-install}) utility.
>
> grub-mkimage is internal implementation detail. It should not be
> mentioned here.
>
>
I tend to agree, but right now it's necessary to understand this.  When
grub-install support for --pubkey matures, this can be removed.


> >                                                                  This
> > +can be done using the @code{--pubkey} option to @command{grub-mkimage}
> > +and manually specifying that the modules required for signature
> > +verification be embedded in @file{core.img}.  For example:
> > +
> > +@example
> > +# First, wrap grub-mkimage to include your public key(s).
> > +cat <<EOF > /root/grub-mkimage-pubkey.sh
> > +#!/bin/sh
> > +/usr/bin/grub-mkimage --pubkey=3D/boot/pubkey.gpg $@@
> > +EOF
> > +chmod +x /root/grub-mkimage-pubkey.sh
> > +# Then, invoke grub-install, explicitly including the `verify'
> > +# module and its dependencies (as verify cannot signature-check
> > +# itself).
> > +grub-install \
> > +  --grub-mkimage=3D/root/grub-mkimage-pubkey.sh \
> > +  --modules=3D"verify gcry_rsa gcry_dsa gcry_sha256 hashsum"\
> > +"gcry_sha1 mpi echo loadenv" \
> > +  /dev/sda
> > +@end example
> > +
>
> Nor should this example really be included.
>

Same thoughts as above.  This should get dropped as part of some future
cleanup, but for the moment I think it's necessary.  It's also already
committed so somewhat moot.


>
> > +An individual file can be signed as follows:
> > +
> > +@example
> > +gpg --detach-sign /path/to/file
> > +@end example
> > +
>
> Should not you specify path to keyring?
>

I think this falls out of scope due to it not being GRUB's job to document
GPG.


>
> > +For successful validation of all of GRUB's subcomponents and the
> > +loaded OS kernel, they must all be signed.  One way to accomplish this
> > +is the following (after having already produced the desired
> > +@file{grub.cfg} file, e.g., by running @command{grub-mkconfig}
> > +(@pxref{Invoking grub-mkconfig}):
> > +
> > +@example
> > +@group
> > +# Edit /dev/shm/passphrase.txt to contain your signing key's passphras=
e
> > +for i in `find /boot -name "*.cfg" -or -name "*.lst" -or \
> > +  -name "*.mod" -or -name "vmlinuz*" -or -name "initrd*" -or \
> > +  -name "grubenv"`;
> > +do
> > +  gpg --batch --detach-sign --passphrase-fd 0 $i < \
> > +    /dev/shm/passphrase.txt
> > +done
> > +shred /dev/shm/passphrase.txt
> > +@end group
> > +@end example
> > +
>
> Not sure if this belongs here. Either it has to be integrated in
> grub-install and documented there or anyone with minimal shell
> programming skills can do it. Nor is this example correct, as it does
> not mention theme files, font files, locale files and others.
>

It's already in as-is.  Cleanup would be great but let that be another
patch.


>
> > +
> > +@item --grub-mkimage=3D@var{program}
> > +Use @var{program} as @command{grub-mkimage}.  This is primarily useful
> > +for advanced users who wish to provide custom arguments to
> > +@command{grub-mkimage}.
>
> For me the main usage is to be able to run grub-install from build
> directory without installing it. I do not know if this omitted
> intentionally, but this is advanced option not required for normal
> usage.
>

That sounds like developer documentation, but I think we both agree that
this is a minor point.  Leaving as-is for now.

Unless there is a strong reason to keep this thread alive, let's move
discussing to the PATCHv1 thread that I will start shortly.

Thanks!
-Jon

--bcaec52994ef68829f04e8f3a389
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi,<br><div class=3D"gmail_extra"><br><div class=3D"gmail_=
quote">On Sun, Sep 29, 2013 at 2:29 AM, Andrey Borzenkov <span dir=3D"ltr">=
&lt;<a href=3D"mailto:arvidjaar@gmail.com" target=3D"_blank">arvidjaar@gmai=
l.com</a>&gt;</span> wrote:<br>






<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">Oh, I just really meant document new option =
to load_env. But thank you<br>
for the efforts!<br></blockquote><div><br></div><div>I originally sent a ve=
rsion of this with my first attempt at a patch for loadenv.c. =C2=A0I figur=
ed since I invested the effort to understand these mechanisms I could give =
back. =C2=A0Plus, the places where I was wrong may be areas to improve thin=
gs. :-)</div>


<div><br></div><div>Also, phcoder has since accepted a variant of this docu=
mentation patch that he edited himself to remove the errors regarding publi=
c key loading being signature checked. =C2=A0However, I like some of your s=
uggestions, so please find below a response on each of them. =C2=A0I will s=
end the corresponding (now smaller) PATCHv1 shortly.</div>





<div>=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8=
ex;border-left:1px #ccc solid;padding-left:1ex">

<br>
=D0=92 Fri, 27 Sep 2013 10:00:37 -0700<br>
Jon McCune &lt;<a href=3D"mailto:jonmccune@google.com" target=3D"_blank">jo=
nmccune@google.com</a>&gt; =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
<div><br>
&gt; =C2=A0* Security:: =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0Authentication and authorisation<br>
&gt; +* Security and signatures:: =C2=A0 =C2=A0 Verifying digital signature=
s in GRUB<br>
<br>
</div>I think it should in subsection. Top level Security which includes<br=
>
subsections Authentication and authorization (current Security) and<br>
Signature verification. There are possibly more topics in the future<br>
and it will unclutter top level menu.<br></blockquote><div><br></div><div>S=
ounds good. Done.</div><div>=C2=A0</div><blockquote class=3D"gmail_quote" s=
tyle=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<div><br>
&gt; =C2=A0@menu<br>
&gt; =C2=A0* biosnum::<br>
&gt; +* check_signatures::<br>
&gt; =C2=A0* chosen::<br>
&gt; =C2=A0* color_highlight::<br>
&gt; =C2=A0* color_normal::<br>
&gt; @@ -2809,6 +2811,27 @@ For an alternative approach which also changes =
BIOS drive mappings for the<br>
&gt; =C2=A0chain-loaded system, @pxref{drivemap}.<br>
&gt;<br>
&gt;<br>
&gt; +@node check_signatures<br>
&gt; +@subsection check_signatures<br>
&gt; +<br>
&gt; +This variable controls whether GRUB enforces digital signature<br>
&gt; +validation (@pxref{Security and signatures}) on all loaded files. =C2=
=A0If<br>
&gt; +@code{check_signatures=3Denforce},<br>
<br>
</div>That looks and sounds strange (to me at least) - how would you pronou=
nce<br>
this sentence? &quot;If set to @samp{enforce}&quot; looks enough, it is in<=
br>
the description of variable so context in unambiguous.<br></blockquote><div=
><br></div><div>I read it as &quot;if check_signatures equals enforce&quot;=
, but your suggestion conveys the same meaning and is also clear to me. =C2=
=A0Done.<br>


</div>

<div>=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8=
ex;border-left:1px #ccc solid;padding-left:1ex">
<div><br>
&gt; +@file{core.img} to load another file @file{foo} (e.g., a loadable<br>
&gt; +module, a configuration file, or a Linux kernel) implicitly invokes<b=
r>
&gt; +@code{verify_detached foo foo.sig} (@pxref{verify_detached}).<br>
&gt; +@code{foo.sig} must contain a valid digital signature over the<br>
&gt; +contents of @code{foo}, which can be verified with a public key<br>
&gt; +currently trusted by GRUB (@pxref{list_trusted}, @pxref{trust}, and<b=
r>
&gt; +@pxref{distrust}). =C2=A0If validation fails, then file @file{foo} ca=
nnot<br>
&gt; +be opened. =C2=A0This failure may halt or otherwise impact the boot<b=
r>
&gt; +process. =C2=A0An initial trusted public key can be embedded within t=
he<br>
&gt; +GRUB @file{core.img} using the @code{--pubkey} option to<br>
&gt; +@command{grub-mkimage} (@pxref{Invoking grub-install}). =C2=A0Present=
ly it<br>
&gt; +is necessary to write a custom wrapper around @command{grub-mkimage}<=
br>
&gt; +using the @code{--grub-mkimage} flag to @command{grub-install}.<br>
&gt; +<br>
<br>
</div>I have a feeling that all this does not belong here, but in Signature=
<br>
verification section.<br></blockquote><div><br></div><div>Done, with approp=
riate cross-references.</div><div>=C2=A0</div><blockquote class=3D"gmail_qu=
ote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex=
">
<div><br>
&gt; +<br>
&gt; =C2=A0@node chosen<br>
&gt; =C2=A0@subsection chosen<br>
&gt;<br>
&gt; @@ -3458,6 +3481,7 @@ you forget a command, you can run the command @c=
ommand{help}<br>
&gt; =C2=A0* cryptomount:: =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 Mount a crypto device<br>
&gt; =C2=A0* date:: =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0Display or set current date and time<br>
&gt; =C2=A0* devicetree:: =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0Load a device tree blob<br>
&gt; +* distrust:: =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0Remove a pubkey from trusted keys<br>
<br>
</div>May be it&#39;s better start new section Security related commands.<b=
r>
Commands are already indexed, so there is no need to have one long<br>
list. Grouping them by functions makes it easier to browse.<br></blockquote=
><div><br></div><div>I did not do this yet. =C2=A0I&#39;m open to the idea,=
 but don&#39;t currently feel comfortable enough with the disk-encryption c=
ommands to ensure I don&#39;t introduce problems.</div>




<div>=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8=
ex;border-left:1px #ccc solid;padding-left:1ex">
<div><br>
&gt;<br>
&gt; +@node distrust<br>
&gt; +@subsection distrust<br>
&gt; +<br>
&gt; +@deffn Command distrust pubkey_id<br>
&gt; +Remove public key @var{pubkey_id} from GRUB&#39;s keyring of trusted =
keys.<br>
<br>
</div>I was not able to do it. It is absolutely unclear which part of<br>
list_trusted output should be used as input to this command. If you<br>
know how it works, please document it with examples.<br></blockquote><div><=
br></div><div>Done. =C2=A0(You use the last 8 hexadecimal digits all concat=
enated together... it&#39;s the same as the output of gpg --fingerprint.)</=
div>

<div>=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8=
ex;border-left:1px #ccc solid;padding-left:1ex">
<div><br>
&gt; +These keys are used to validate signatures when<br>
&gt; +@code{check_signatures=3Denforce} (@pxref{check_signatures}), and by =
some<br>
&gt; +invocations of @command{verify_detached} (@pxref{verify_detached}).<b=
r>
&gt; +@xref{Security and signatures} for more information.<br>
&gt; +@end deffn<br>
&gt;<br>
<br>
</div>Is it necessary to repeat the same over and over again in every comma=
nd<br>
description. Reference to section where they are described seems to be<br>
enough.<br></blockquote><div><br></div><div>Tried to trim it down and use c=
ross-references instead.</div><div>=C2=A0</div><blockquote class=3D"gmail_q=
uote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1e=
x">
<div>&gt;<br>
&gt; +@node list_trusted<br>
&gt; +@subsection list_trusted<br>
&gt; +<br>
&gt; +@deffn Command list_trusted<br>
&gt; +List all public keys trusted by GRUB for validating signatures.<br>
<br>
</div>Please document what is actually output (fingerprint) and how it can =
be<br>
used in distrust to forget the key.<br></blockquote><div><br></div><div>Don=
e.</div><div>=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:=
0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<div><br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 These<br>
&gt; +public keys are used implicitly when environment variable<br>
&gt; +@code{check_signatures=3Denforce} (@pxref{check_signatures}), and by =
some<br>
&gt; +invocations of @command{verify_detached}. =C2=A0@xref{Security and<br=
>
&gt; +signatures} for more information.<br>
&gt; +@end deffn<br>
&gt;<br>
<br>
</div>repetition?<br></blockquote><div><br></div><div>Agree. Dropped.</div>=
<div>=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8=
ex;border-left:1px #ccc solid;padding-left:1ex">
<div><br>
&gt; =C2=A0@node load_env<br>
&gt; =C2=A0@subsection load_env<br>
&gt;<br>
&gt; -@deffn Command load_env [@option{-f} file]<br>
&gt; +@deffn Command load_env [@option{-f} file] [@option{-s}] [whitelisted=
_variable_name] @dots{}<br>
<br>
</div>I think it is better to document long options. They make scripts also=
<br>
more readable.<br></blockquote><div><br></div><div>Agree. Done.</div><div>=
=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;bo=
rder-left:1px #ccc solid;padding-left:1ex">
<div><br>
&gt; +@node trust<br>
&gt; +@subsection trust<br>
&gt; +<br>
&gt; +@deffn Command trust pubkey_file<br>
&gt; +Read public key from @var{pubkey_file} and add it to GRUB&#39;s inter=
nal<br>
&gt; +list of trusted public keys. =C2=A0These keys are used to validate di=
gital<br>
&gt; +signatures when @code{check_signatures=3Denforce}.<br>
<br>
</div>When @var{check_signatures} is set to @samp{enforce}.<br></blockquote=
><div><br></div><div>Done. =C2=A0Note that I did not use @var{}. =C2=A0The =
texinfo documentation suggests that @var is for &quot;metasyntactic&quot; v=
ariables. =C2=A0I.e., it is appropriate for values that the user replaces, =
like pubkey_file, but not for explicit names, like check_signatures. =C2=A0=
Whether @samp{} is more appropriate than @code{} I cannot say. =C2=A0I did =
check the generated html, pdf, and info results, and these values look to b=
e formatted correctly to me.</div>



<div>=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8=
ex;border-left:1px #ccc solid;padding-left:1ex">
<div><br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 Note that if<br>
&gt; +@code{check_signatures=3Denforce} when this command is run, then<br>
&gt; +@var{pubkey_file} must itself be signed<br>
<br>
</div>Really? Code explicitly disables all filters (including signature<br>
verification) and quick test allows me to trust key without having<br>
valid trusted key. I do not know if this is intentional.<br></blockquote><d=
iv><br></div><div>You are right. =C2=A0I was mistaken about this functional=
ity when I first wrote this documentation (at the time I did not understand=
 the disable_...() calls). =C2=A0As I was not the author, I cannot say whet=
her this behavior is intentional or not. =C2=A0If it is not intentional, th=
en that is a bug, and should probably be resolved independently from this d=
ocumentation patch. =C2=A0(My personal opinion is that it is indeed a bug, =
and only disabling the compression filters would be more appropriate. Perha=
ps I will start another thread to discuss.) =C2=A0Corrected the documentati=
on to reflect the current functionality.</div>



<div>=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8=
ex;border-left:1px #ccc solid;padding-left:1ex">
<div><br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 such that an already-loaded<br>
&gt; +public key (@pxref{list_trusted}) can validate that signature. =C2=A0=
A<br>
&gt; +public key hierarchy can thus be constructed.<br>
&gt; +@xref{Security and signatures} for more information.<br>
&gt; +@end deffn<br>
&gt; +<br>
&gt;<br>
&gt; =C2=A0@node unset<br>
&gt; =C2=A0@subsection unset<br>
&gt; @@ -4640,6 +4736,25 @@ only on PC BIOS platforms.<br>
&gt; =C2=A0@end ignore<br>
&gt;<br>
&gt;<br>
&gt; +@node verify_detached<br>
&gt; +@subsection verify_detached<br>
&gt; +<br>
&gt; +@deffn Command verify_detached file signature_file [pubkey_file]<br>
&gt; +Verifies a GPG-style detached signature, where the signed file is<br>
&gt; +@var{file}, and the signature itself is in file @var{signature_file}.=
<br>
&gt; +Optionally, a specific public key to use can be specified using<br>
&gt; +@var{pubkey_file}. =C2=A0Otherwise, public keys from GRUB&#39;s trust=
ed keys<br>
&gt; +(@pxref{list_trusted}, @pxref{trust}, and @pxref{distrust}) are<br>
&gt; +tried. =C2=A0Note that, when @code{check_signatures=3Denforce}, an ex=
plicitly<br>
&gt; +identified @var{pubkey_file} must itself be signed by an<br>
&gt; +already-trusted key.<br>
<br>
</div>Same. Not tested, but code explicitly disables all filters when readi=
ng<br>
all three files.<br></blockquote><div><br></div><div>You are right. =C2=A0C=
orrected.</div><div>=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"=
margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<div><br>
&gt; +@node Security and signatures<br>
&gt; +@chapter Security considerations when using digital signatures<br>
&gt; +<br>
&gt; +GRUB&#39;s @file{core.img} can optionally provide enforcement that al=
l<br>
&gt; +files subsequently read from disk are covered by a valid digital<br>
&gt; +signature. =C2=A0This includes GRUB configuration files, the GRUB<br>
&gt; +environment block, GRUB loadable modules and their dependency files,<=
br>
&gt; +and loaded operating system files such as a Linux kernel.<br>
<br>
</div>theme files, font files and whatever else including arguments to hash=
<br>
checks. Really, &quot;all&quot; means &quot;all&quot;, there is no need to =
explicitly list<br>
what it comprises.<br></blockquote><div><br></div><div>All does not mean ar=
guments to verify_detached if a public key file is explicitly listed, or ar=
guments to trust. =C2=A0It is probably better to explicitly mention these t=
wo exceptions. =C2=A0Done.</div>



<div>=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8=
ex;border-left:1px #ccc solid;padding-left:1ex">
<div><br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 This<br>
&gt; +document does @strong{not} cover how to ensure that your platform&#39=
;s<br>
&gt; +firmware (e.g., GNU Coreboot or UEFI Secure Boot) validates<br>
&gt; +@file{core.img}.<br>
&gt; +<br>
&gt; +GRUB uses GPG-style detached signatures (meaning that a file<br>
&gt; +@file{foo.sig} will be produced when file @file{foo} is signed), and<=
br>
&gt; +currently supports the DSA signing algorithm. =C2=A0Both 2048-bit and=
<br>
&gt; +3072-bit keys are supported. A signing key can be generated as<br>
&gt; +follows:<br>
&gt; +<br>
&gt; +@example<br>
&gt; +gpg --gen-key<br>
&gt; +@end example<br>
&gt; +<br>
<br>
</div>I think path to keyring is needed here to make it obvious you can hav=
e<br>
more than one.<br></blockquote><div><br></div><div>I don&#39;t want to get =
too tangled up in also documenting gpg. =C2=A0I&#39;m not opposed to this, =
but prefer to consider it out of scope for the current patch.</div><div>=C2=
=A0</div>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">
<div><br>
&gt; +The corresponding public key must be embedded in @file{core.img} when=
<br>
&gt; +executing the @command{grub-mkimage} command (typically as part of<br=
>
&gt; +@command{grub-install}, @pxref{Invoking grub-install}) utility.<br>
<br>
</div>grub-mkimage is internal implementation detail. It should not be<br>
mentioned here.<br>
<div><br></div></blockquote><div><br></div><div>I tend to agree, but right =
now it&#39;s necessary to understand this. =C2=A0When grub-install support =
for --pubkey matures, this can be removed.</div><div>=C2=A0</div><blockquot=
e class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc sol=
id;padding-left:1ex">
<div>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0This<br>
&gt; +can be done using the @code{--pubkey} option to @command{grub-mkimage=
}<br>
&gt; +and manually specifying that the modules required for signature<br>
&gt; +verification be embedded in @file{core.img}. =C2=A0For example:<br>
&gt; +<br>
&gt; +@example<br>
&gt; +# First, wrap grub-mkimage to include your public key(s).<br>
&gt; +cat &lt;&lt;EOF &gt; /root/grub-mkimage-pubkey.sh<br>
&gt; +#!/bin/sh<br>
&gt; +/usr/bin/grub-mkimage --pubkey=3D/boot/pubkey.gpg $@@<br>
&gt; +EOF<br>
&gt; +chmod +x /root/grub-mkimage-pubkey.sh<br>
&gt; +# Then, invoke grub-install, explicitly including the `verify&#39;<br=
>
&gt; +# module and its dependencies (as verify cannot signature-check<br>
&gt; +# itself).<br>
&gt; +grub-install \<br>
&gt; + =C2=A0--grub-mkimage=3D/root/grub-mkimage-pubkey.sh \<br>
&gt; + =C2=A0--modules=3D&quot;verify gcry_rsa gcry_dsa gcry_sha256 hashsum=
&quot;\<br>
&gt; +&quot;gcry_sha1 mpi echo loadenv&quot; \<br>
&gt; + =C2=A0/dev/sda<br>
&gt; +@end example<br>
&gt; +<br>
<br>
</div>Nor should this example really be included.<br></blockquote><div><br>=
</div><div>Same thoughts as above. =C2=A0This should get dropped as part of=
 some future cleanup, but for the moment I think it&#39;s necessary. =C2=A0=
It&#39;s also already committed so somewhat moot.</div>
<div>=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8=
ex;border-left:1px #ccc solid;padding-left:1ex">
<div><br>
&gt; +An individual file can be signed as follows:<br>
&gt; +<br>
&gt; +@example<br>
&gt; +gpg --detach-sign /path/to/file<br>
&gt; +@end example<br>
&gt; +<br>
<br>
</div>Should not you specify path to keyring?<br></blockquote><div><br></di=
v><div>I think this falls out of scope due to it not being GRUB&#39;s job t=
o document GPG.</div><div>=C2=A0</div><blockquote class=3D"gmail_quote" sty=
le=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">

<div><br>
&gt; +For successful validation of all of GRUB&#39;s subcomponents and the<=
br>
&gt; +loaded OS kernel, they must all be signed. =C2=A0One way to accomplis=
h this<br>
&gt; +is the following (after having already produced the desired<br>
&gt; +@file{grub.cfg} file, e.g., by running @command{grub-mkconfig}<br>
&gt; +(@pxref{Invoking grub-mkconfig}):<br>
&gt; +<br>
&gt; +@example<br>
&gt; +@group<br>
&gt; +# Edit /dev/shm/passphrase.txt to contain your signing key&#39;s pass=
phrase<br>
&gt; +for i in `find /boot -name &quot;*.cfg&quot; -or -name &quot;*.lst&qu=
ot; -or \<br>
&gt; + =C2=A0-name &quot;*.mod&quot; -or -name &quot;vmlinuz*&quot; -or -na=
me &quot;initrd*&quot; -or \<br>
&gt; + =C2=A0-name &quot;grubenv&quot;`;<br>
&gt; +do<br>
&gt; + =C2=A0gpg --batch --detach-sign --passphrase-fd 0 $i &lt; \<br>
&gt; + =C2=A0 =C2=A0/dev/shm/passphrase.txt<br>
&gt; +done<br>
&gt; +shred /dev/shm/passphrase.txt<br>
&gt; +@end group<br>
&gt; +@end example<br>
&gt; +<br>
<br>
</div>Not sure if this belongs here. Either it has to be integrated in<br>
grub-install and documented there or anyone with minimal shell<br>
programming skills can do it. Nor is this example correct, as it does<br>
not mention theme files, font files, locale files and others.<br></blockquo=
te><div><br></div><div>It&#39;s already in as-is. =C2=A0Cleanup would be gr=
eat but let that be another patch.</div><div>=C2=A0</div><blockquote class=
=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padd=
ing-left:1ex">

<div><br>
&gt; +<br>
&gt; +@item --grub-mkimage=3D@var{program}<br>
&gt; +Use @var{program} as @command{grub-mkimage}. =C2=A0This is primarily =
useful<br>
&gt; +for advanced users who wish to provide custom arguments to<br>
&gt; +@command{grub-mkimage}.<br>
<br>
</div>For me the main usage is to be able to run grub-install from build<br=
>
directory without installing it. I do not know if this omitted<br>
intentionally, but this is advanced option not required for normal<br>
usage.<br>
</blockquote></div><br></div><div class=3D"gmail_extra">That sounds like de=
veloper documentation, but I think we both agree that this is a minor point=
. =C2=A0Leaving as-is for now.</div><div class=3D"gmail_extra"><br></div><d=
iv class=3D"gmail_extra">
Unless there is a strong reason to keep this thread alive, let&#39;s move d=
iscussing to the PATCHv1 thread that I will start shortly.</div><div class=
=3D"gmail_extra"><br></div><div class=3D"gmail_extra">Thanks!</div><div cla=
ss=3D"gmail_extra">
-Jon</div><div class=3D"gmail_extra"><br></div><div class=3D"gmail_extra"><=
br></div></div>

--bcaec52994ef68829f04e8f3a389--

