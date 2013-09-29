Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VQDJv-0006Ep-9d
	for mharc-grub-devel@gnu.org; Sun, 29 Sep 2013 05:29:43 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42284)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VQDJn-0006EO-Ig
	for grub-devel@gnu.org; Sun, 29 Sep 2013 05:29:42 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VQDJg-00084A-TF
	for grub-devel@gnu.org; Sun, 29 Sep 2013 05:29:35 -0400
Received: from mail-la0-x22c.google.com ([2a00:1450:4010:c03::22c]:52656)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VQDJg-00083h-Fg
	for grub-devel@gnu.org; Sun, 29 Sep 2013 05:29:28 -0400
Received: by mail-la0-f44.google.com with SMTP id eo20so3534747lab.3
	for <grub-devel@gnu.org>; Sun, 29 Sep 2013 02:29:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:cc:subject:message-id:in-reply-to:references
	:mime-version:content-type:content-transfer-encoding;
	bh=85YiuBP6CghzA9T9Dr+roZTUDh2/G8yvIxDzPykqPnw=;
	b=vcETEkiNZ6/Hlh/pzc0VaeNl69iGBpJhwFHGJEcagv4JYYuwO6TVozw8s/JkcmnZZG
	PUmSNjryysPY21EvIFOKtY+Ce0cDQH7f5MEB1a24sz40HfokesK9UYuO1yJg75mQzpG5
	iSrzvt4j1uYJDr6P3rR5nQ3wXwSabKc0T5LFoTdYKyftlPSwD6Y6IJ3Lb0Ua642JqN1A
	8pSWbI6UqO6RnqU82ht/tvRKbpJtNBE4bisLcxN73mQUzF9hzX7OQGnTKbmJ1ZzCUIui
	nUu1+UHTKR0tJLV6V1GpC1IGdGRykZTls17cSlzsDqgHHoDl1yf2EiDdCT6DxWkMuq1e
	ZY4g==
X-Received: by 10.112.210.136 with SMTP id mu8mr17085843lbc.25.1380446967437; 
	Sun, 29 Sep 2013 02:29:27 -0700 (PDT)
Received: from opensuse.site (ppp91-76-150-246.pppoe.mtu-net.ru.
	[91.76.150.246])
	by mx.google.com with ESMTPSA id u18sm11878483lbp.4.1969.12.31.16.00.00
	(version=SSLv3 cipher=RC4-SHA bits=128/128);
	Sun, 29 Sep 2013 02:29:26 -0700 (PDT)
Date: Sun, 29 Sep 2013 13:29:21 +0400
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH v0] Additional security-relevant documentation
Message-ID: <20130929132921.4b0d9a76@opensuse.site>
In-Reply-To: <1380301237-19071-1-git-send-email-jonmccune@google.com>
References: <1380301237-19071-1-git-send-email-jonmccune@google.com>
X-Mailer: Claws Mail 3.9.0 (GTK+ 2.24.18; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=KOI8-R
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c03::22c
Cc: jonmccune@google.com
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
X-List-Received-Date: Sun, 29 Sep 2013 09:29:42 -0000

Oh, I just really meant document new option to load_env. But thank you
for the efforts!

В Fri, 27 Sep 2013 10:00:37 -0700
Jon McCune <jonmccune@google.com> пишет:

>  * Security::                    Authentication and authorisation
> +* Security and signatures::     Verifying digital signatures in GRUB

I think it should in subsection. Top level Security which includes
subsections Authentication and authorization (current Security) and
Signature verification. There are possibly more topics in the future
and it will unclutter top level menu.

>  @menu
>  * biosnum::
> +* check_signatures::
>  * chosen::
>  * color_highlight::
>  * color_normal::
> @@ -2809,6 +2811,27 @@ For an alternative approach which also changes BIOS drive mappings for the
>  chain-loaded system, @pxref{drivemap}.
>  
>  
> +@node check_signatures
> +@subsection check_signatures
> +
> +This variable controls whether GRUB enforces digital signature
> +validation (@pxref{Security and signatures}) on all loaded files.  If
> +@code{check_signatures=enforce}, 

That looks and sounds strange (to me at least) - how would you pronounce
this sentence? "If set to @samp{enforce}" looks enough, it is in
the description of variable so context in unambiguous.  

> +@file{core.img} to load another file @file{foo} (e.g., a loadable
> +module, a configuration file, or a Linux kernel) implicitly invokes
> +@code{verify_detached foo foo.sig} (@pxref{verify_detached}).
> +@code{foo.sig} must contain a valid digital signature over the
> +contents of @code{foo}, which can be verified with a public key
> +currently trusted by GRUB (@pxref{list_trusted}, @pxref{trust}, and
> +@pxref{distrust}).  If validation fails, then file @file{foo} cannot
> +be opened.  This failure may halt or otherwise impact the boot
> +process.  An initial trusted public key can be embedded within the
> +GRUB @file{core.img} using the @code{--pubkey} option to
> +@command{grub-mkimage} (@pxref{Invoking grub-install}).  Presently it
> +is necessary to write a custom wrapper around @command{grub-mkimage}
> +using the @code{--grub-mkimage} flag to @command{grub-install}.
> +

I have a feeling that all this does not belong here, but in Signature
verification section.

> +
>  @node chosen
>  @subsection chosen
>  
> @@ -3458,6 +3481,7 @@ you forget a command, you can run the command @command{help}
>  * cryptomount::                 Mount a crypto device
>  * date::                        Display or set current date and time
>  * devicetree::                  Load a device tree blob
> +* distrust::                    Remove a pubkey from trusted keys

May be it's better start new section Security related commands.
Commands are already indexed, so there is no need to have one long
list. Grouping them by functions makes it easier to browse.

>  
> +@node distrust
> +@subsection distrust
> +
> +@deffn Command distrust pubkey_id
> +Remove public key @var{pubkey_id} from GRUB's keyring of trusted keys.

I was not able to do it. It is absolutely unclear which part of
list_trusted output should be used as input to this command. If you
know how it works, please document it with examples.

> +These keys are used to validate signatures when
> +@code{check_signatures=enforce} (@pxref{check_signatures}), and by some
> +invocations of @command{verify_detached} (@pxref{verify_detached}).
> +@xref{Security and signatures} for more information.
> +@end deffn
>  

Is it necessary to repeat the same over and over again in every command
description. Reference to section where they are described seems to be
enough.
>  
> +@node list_trusted
> +@subsection list_trusted
> +
> +@deffn Command list_trusted
> +List all public keys trusted by GRUB for validating signatures. 

Please document what is actually output (fingerprint) and how it can be
used in distrust to forget the key.

>                                                                 These
> +public keys are used implicitly when environment variable
> +@code{check_signatures=enforce} (@pxref{check_signatures}), and by some
> +invocations of @command{verify_detached}.  @xref{Security and
> +signatures} for more information.
> +@end deffn
>  

repetition?

>  @node load_env
>  @subsection load_env
>  
> -@deffn Command load_env [@option{-f} file]
> +@deffn Command load_env [@option{-f} file] [@option{-s}] [whitelisted_variable_name] @dots{}

I think it is better to document long options. They make scripts also
more readable.

> +@node trust
> +@subsection trust
> +
> +@deffn Command trust pubkey_file
> +Read public key from @var{pubkey_file} and add it to GRUB's internal
> +list of trusted public keys.  These keys are used to validate digital
> +signatures when @code{check_signatures=enforce}.

When @var{check_signatures} is set to @samp{enforce}.

>                                                   Note that if
> +@code{check_signatures=enforce} when this command is run, then
> +@var{pubkey_file} must itself be signed

Really? Code explicitly disables all filters (including signature
verification) and quick test allows me to trust key without having
valid trusted key. I do not know if this is intentional.

>                                           such that an already-loaded
> +public key (@pxref{list_trusted}) can validate that signature.  A
> +public key hierarchy can thus be constructed.
> +@xref{Security and signatures} for more information.
> +@end deffn
> +
>  
>  @node unset
>  @subsection unset
> @@ -4640,6 +4736,25 @@ only on PC BIOS platforms.
>  @end ignore
>  
>  
> +@node verify_detached
> +@subsection verify_detached
> +
> +@deffn Command verify_detached file signature_file [pubkey_file]
> +Verifies a GPG-style detached signature, where the signed file is
> +@var{file}, and the signature itself is in file @var{signature_file}.
> +Optionally, a specific public key to use can be specified using
> +@var{pubkey_file}.  Otherwise, public keys from GRUB's trusted keys
> +(@pxref{list_trusted}, @pxref{trust}, and @pxref{distrust}) are
> +tried.  Note that, when @code{check_signatures=enforce}, an explicitly
> +identified @var{pubkey_file} must itself be signed by an
> +already-trusted key.

Same. Not tested, but code explicitly disables all filters when reading
all three files.

> +@node Security and signatures
> +@chapter Security considerations when using digital signatures
> +
> +GRUB's @file{core.img} can optionally provide enforcement that all
> +files subsequently read from disk are covered by a valid digital
> +signature.  This includes GRUB configuration files, the GRUB
> +environment block, GRUB loadable modules and their dependency files,
> +and loaded operating system files such as a Linux kernel. 

theme files, font files and whatever else including arguments to hash
checks. Really, "all" means "all", there is no need to explicitly list
what it comprises.

>                                                             This
> +document does @strong{not} cover how to ensure that your platform's
> +firmware (e.g., GNU Coreboot or UEFI Secure Boot) validates
> +@file{core.img}.
> +
> +GRUB uses GPG-style detached signatures (meaning that a file
> +@file{foo.sig} will be produced when file @file{foo} is signed), and
> +currently supports the DSA signing algorithm.  Both 2048-bit and
> +3072-bit keys are supported. A signing key can be generated as
> +follows:
> +
> +@example
> +gpg --gen-key
> +@end example
> +

I think path to keyring is needed here to make it obvious you can have
more than one.

> +The corresponding public key must be embedded in @file{core.img} when
> +executing the @command{grub-mkimage} command (typically as part of
> +@command{grub-install}, @pxref{Invoking grub-install}) utility.

grub-mkimage is internal implementation detail. It should not be
mentioned here.

>                                                                  This
> +can be done using the @code{--pubkey} option to @command{grub-mkimage}
> +and manually specifying that the modules required for signature
> +verification be embedded in @file{core.img}.  For example:
> +
> +@example
> +# First, wrap grub-mkimage to include your public key(s).
> +cat <<EOF > /root/grub-mkimage-pubkey.sh
> +#!/bin/sh
> +/usr/bin/grub-mkimage --pubkey=/boot/pubkey.gpg $@@
> +EOF
> +chmod +x /root/grub-mkimage-pubkey.sh
> +# Then, invoke grub-install, explicitly including the `verify'
> +# module and its dependencies (as verify cannot signature-check
> +# itself).
> +grub-install \
> +  --grub-mkimage=/root/grub-mkimage-pubkey.sh \
> +  --modules="verify gcry_rsa gcry_dsa gcry_sha256 hashsum"\
> +"gcry_sha1 mpi echo loadenv" \
> +  /dev/sda
> +@end example
> +

Nor should this example really be included.

> +An individual file can be signed as follows:
> +
> +@example
> +gpg --detach-sign /path/to/file
> +@end example
> +

Should not you specify path to keyring?

> +For successful validation of all of GRUB's subcomponents and the
> +loaded OS kernel, they must all be signed.  One way to accomplish this
> +is the following (after having already produced the desired
> +@file{grub.cfg} file, e.g., by running @command{grub-mkconfig}
> +(@pxref{Invoking grub-mkconfig}):
> +
> +@example
> +@group
> +# Edit /dev/shm/passphrase.txt to contain your signing key's passphrase
> +for i in `find /boot -name "*.cfg" -or -name "*.lst" -or \
> +  -name "*.mod" -or -name "vmlinuz*" -or -name "initrd*" -or \
> +  -name "grubenv"`;
> +do
> +  gpg --batch --detach-sign --passphrase-fd 0 $i < \
> +    /dev/shm/passphrase.txt
> +done
> +shred /dev/shm/passphrase.txt
> +@end group
> +@end example
> +

Not sure if this belongs here. Either it has to be integrated in
grub-install and documented there or anyone with minimal shell
programming skills can do it. Nor is this example correct, as it does
not mention theme files, font files, locale files and others.

> +
> +@item --grub-mkimage=@var{program}
> +Use @var{program} as @command{grub-mkimage}.  This is primarily useful
> +for advanced users who wish to provide custom arguments to
> +@command{grub-mkimage}.

For me the main usage is to be able to run grub-install from build
directory without installing it. I do not know if this omitted
intentionally, but this is advanced option not required for normal
usage.

