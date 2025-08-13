Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 14499C87FCF
	for <grub-devel@archiver.kernel.org>; Wed, 13 Aug 2025 22:21:58 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1umJq9-0007jE-7g; Wed, 13 Aug 2025 18:21:01 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <arraybolt3@gmail.com>)
 id 1umJq6-0007j0-Ll
 for grub-devel@gnu.org; Wed, 13 Aug 2025 18:20:59 -0400
Received: from mail-io1-xd36.google.com ([2607:f8b0:4864:20::d36])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <arraybolt3@gmail.com>)
 id 1umJq0-0000Ij-0T
 for grub-devel@gnu.org; Wed, 13 Aug 2025 18:20:58 -0400
Received: by mail-io1-xd36.google.com with SMTP id
 ca18e2360f4ac-88432e1fd37so778639f.2
 for <grub-devel@gnu.org>; Wed, 13 Aug 2025 15:20:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1755123649; x=1755728449; darn=gnu.org;
 h=mime-version:references:in-reply-to:message-id:subject:cc:to:from
 :date:from:to:cc:subject:date:message-id:reply-to;
 bh=X5z0Tb+aZT/ng9Ug8YxUxSm9cjcs2SBq1MbPlZAze1w=;
 b=inNgAsrNkexw1gLJCwVZHjJvGBLr9cCa9ZthUdCQAw0owrQvXUBJprvloq1BwlDuDi
 E7L2bEREewOVsuebfbF7uRBAgKa1Tg4WDD7a0Ra55ovpyXxY+SnHn1ljAqb9ZZ1PTNVw
 PGOm6m6LS6Hk4zbhgj4ZB0JT48V7VJxYkrw7g2w0iQaDJEf0/fLOCD+quc06IdHwdru8
 N0qWXd+5OON9PchqbSSFG16j5NYIYcpyF9ZR6PVPLhSOH/J2vzcrGkeROVSRxg0NFMvm
 U7MzqFKNfF7+bBuHHbPKz2zi7VvIj6bxeSqJ293hqx4CGhaW4XoGLZSVRvDY+35PzKBD
 qNsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1755123649; x=1755728449;
 h=mime-version:references:in-reply-to:message-id:subject:cc:to:from
 :date:x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=X5z0Tb+aZT/ng9Ug8YxUxSm9cjcs2SBq1MbPlZAze1w=;
 b=HA/X9ssR99+qiwlsiaT/6Od68abnTRki6EhZ02Jr+GdXi9zVUDYXfC0zYhUpgQhUI+
 uNRdY/Or4fdA1SDIU1raFryYFJR6OtEd2JTBsgwYTkBBt3papYwhMBYgWMrLBmr2ap+5
 cGsYbD2U4z1n1gr3bOv+v5m8hPYBa2Usx4eI+nUd02hgGwGLQYmMQsBY7k4BgdpFuPj+
 xvMJVhqNetGnlNmI207PCwrOC3jgAbAii/GhK9G5L0XAcDngIx/GJdfo5aLIaFnd7hfG
 XRw9qBkf2qAOOf/VwU3oaQ/eqwGkKqdg4PhTkNFRj/cjgnypI6HK90frZFjYIqVqPmSY
 VnwA==
X-Gm-Message-State: AOJu0YwrFKPOUSXOf0NnNpKtnEM2Y0N5k+8Kk5D0Lvp6TwtNtAjStEH4
 TELoe1xoAAgTQgWq8swG6oR1O+8S2nFpH9FzCBv1hTz62kAncadKZlbc
X-Gm-Gg: ASbGncssFSlBi1dKl4bcWt9HsSlpu7mpKo+Xs6ir+1m1TBO12BPp75ekeGpKQsCJBms
 /UStQScYZFhcwpmvzuamM/aFyJTEueGnG+Xzg5ToYPx0RAOvN4xRQWD4jSzt38QR/n6MgbZi5Ef
 BUR+w1NETLGaIGhvX7TDg42R9Bzt1hLSall9N8VJuFmtxdTIBzUmKg6djRbnyGWrMpx5HK2qbsT
 WaywbzfenC75Z5LJYZA6ibjxZJQ5MiaPy6XAAIPBtS/nh5di+dZbRXR2Fy5L288qv2ozkJsQJC/
 upVvrZamz4w4TYaLPNQDc2nyuwkAKmTLgs3RP7np9yW4sW+Ds9AUXOJN4HQAM48ZTkiqungf/87
 YECHZ6yeGik/DxgGSxphjX3Q5p1qa/w==
X-Google-Smtp-Source: AGHT+IHoLOCTOidURwavCe41qv1HE92902Cd49ItWyaW512wtcsMFdx1sqvVLMd5H1n7YpGuOFwxpg==
X-Received: by 2002:a92:cdaf:0:b0:3e5:4844:4261 with SMTP id
 e9e14a558f8ab-3e570986f2emr4939025ab.6.1755123649157; 
 Wed, 13 Aug 2025 15:20:49 -0700 (PDT)
Received: from kf-m2g5 ([2607:fb91:1183:972:ee53:76c5:e875:9619])
 by smtp.gmail.com with ESMTPSA id
 e9e14a558f8ab-3e56d695345sm5639535ab.11.2025.08.13.15.20.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 13 Aug 2025 15:20:48 -0700 (PDT)
Date: Wed, 13 Aug 2025 17:20:40 -0500
From: Aaron Rainbolt <arraybolt3@gmail.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, xen-devel@lists.xenproject.org
Subject: Re: [PATCH v4 2/2] kern/xen: Add Xen command line parsing
Message-ID: <20250813172040.0cfa448c@kf-m2g5>
In-Reply-To: <20250813142711.l4jxlgjk426ansab@tomti.i.net-space.pl>
References: <20250804234816.3d14f53f@kf-m2g5> <20250804234911.3cc3997c@kf-m2g5>
 <20250804235009.30e39bd9@kf-m2g5>
 <20250812170211.q7ezlveygfsdkz34@tomti.i.net-space.pl>
 <20250812185515.436a33da@kf-m2g5>
 <20250813142711.l4jxlgjk426ansab@tomti.i.net-space.pl>
X-Mailer: Claws Mail 4.3.1 (GTK 3.24.41; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::d36;
 envelope-from=arraybolt3@gmail.com; helo=mail-io1-xd36.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001, SPF_HELO_NONE=0.001,
 T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============3497393597933522798=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============3497393597933522798==
Content-Type: multipart/signed; boundary="Sig_/xQ7TOZpPkPghI2PHTM1mjdI";
 protocol="application/pgp-signature"; micalg=pgp-sha512

--Sig_/xQ7TOZpPkPghI2PHTM1mjdI
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

On Wed, 13 Aug 2025 16:27:11 +0200
Daniel Kiper <dkiper@net-space.pl> wrote:

> On Tue, Aug 12, 2025 at 06:55:15PM -0500, Aaron Rainbolt wrote:
> > On Tue, 12 Aug 2025 19:02:11 +0200 Daniel Kiper
> > <dkiper@net-space.pl> wrote: =20
> > > On Mon, Aug 04, 2025 at 11:50:09PM -0500, Aaron Rainbolt wrote: =20
> > > > Xen traditionally allows customizing guest behavior by passing
> > > > arguments to the VM kernel via the kernel command line. This is
> > > > no longer possible when using GRUB with Xen, as the kernel
> > > > command line is decided by the GRUB configuration file within
> > > > the guest, not data passed to the guest by Xen.
> > > >
> > > > To work around this limitation, enable GRUB to parse a command
> > > > line passed to it by Xen, and expose data from the command line
> > > > to the GRUB configuration as environment variables. These
> > > > variables can be used in the GRUB configuration for any desired
> > > > purpose, such as extending the kernel command line passed to
> > > > the guest. The command line format is inspired by the Linux
> > > > kernel's command line format.
> > > >
> > > > To reduce the risk of misuse, abuse, or accidents in
> > > > production, the command line will only be parsed if it consists
> > > > entirely of 7-bit ASCII characters, only alphabetical
> > > > characters and underscores are permitted in variable names, and
> > > > all variable names must start with the string "xen_grub_env_".
> > > > This also allows room for expanding the command line arguments
> > > > accepted by GRUB in the future, should other arguments end up
> > > > becoming desirable in the future.
> > > >
> > > > Signed-off-by: Aaron Rainbolt <arraybolt3@gmail.com> =20
>=20
> [...]
>=20
> > > > diff --git a/grub-core/kern/i386/xen/pvh.c
> > > > b/grub-core/kern/i386/xen/pvh.c index 91fbca8..a8988d2 100644
> > > > --- a/grub-core/kern/i386/xen/pvh.c +++
> > > > b/grub-core/kern/i386/xen/pvh.c @@ -321,6 +321,8 @@ void
> > > >  grub_xen_setup_pvh (void)
> > > >  {
> > > >    grub_addr_t par;
> > > > +  const char *xen_cmdline;
> > > > +  int i;
> > > >
> > > >    grub_xen_cpuid_base ();
> > > >    grub_xen_setup_hypercall_page ();
> > > > @@ -352,6 +354,27 @@ grub_xen_setup_pvh (void)
> > > >    grub_xen_mm_init_regions ();
> > > >
> > > >    grub_rsdp_addr =3D pvh_start_info->rsdp_paddr;
> > > > +
> > > > +  xen_cmdline =3D (const char *) pvh_start_info->cmdline_paddr;
> > > > +  for (i =3D 0; i < GRUB_XEN_MAX_GUEST_CMDLINE; i++)
> > > > +    {
> > > > +      if (xen_cmdline[i] =3D=3D '\0') =20
> > >
> > > This code still does not make a lot of sense for me. You have NUL
> > > check in grub_parse_xen_cmdline(). So, you duplicate the check
> > > here...
> > >
> > > I would just fire grub_strncpy() here and forget... =20
> >
> > I guess it depends on how you view
> > grub_xen_start_page_addr->cmd_line's semantics. In my mind,
> > cmd_line is a NUL-terminated string, always. If you boot in PV
> > mode, Xen ensures it's a NUL-terminated string, so it's reasonable
> > for code in GRUB to assume it will be one. If you boot in PVH mode,
> > it starts out initialized to all zeros which is technically a
> > NUL-terminated string, and the code that exists here ensures that
> > if we copy the kernel command line to cmd_line, it will still be a
> > NUL-terminated string. If we use a "bare" grub_strncpy() here, then
> > if someone passes a kernel command line larger than
> > GRUB_XEN_MAX_GUEST_CMDLINE - 1, cmd_line will end up not being
> > NUL-terminated anymore, and any code added to GRUB in the future
> > that assumes it is a NUL-terminated string may buffer overflow.
> >
> > One could argue "let's keep the NUL check here and remove it from
> > grub_parse_xen_cmdline()", but that doesn't work either because we
> > only get to control the contents of cmd_line if we boot in PVH
> > mode. If instead we boot in PV mode, cmd_line is initialized by Xen
> > itself. GRUB receives a pre-populated and ready-to-use start_info
> > struct directly from the hypervisor in this scenario. Xen is
> > supposed to ensure that start_info is always NUL-terminated, but if
> > there's ever a bug in Xen that breaks that assumption, that could
> > result in bad things happening, the same as if we didn't do the NUL
> > check in grub_xen_setup_pvh(). Now of course there's nothing we can
> > do about Xen possibly being buggy (if it gives us a
> > GRUB_XEN_MAX_GUEST_CMDLINE-long buffer with no NUL terminator, too
> > bad), but we can at least make sure that we're ready for that
> > eventuality. That's why I like having both NUL checks - we're ready
> > for if Xen does things wrong, and any future code that isn't ready
> > for that eventuality will still work if things go wrong, at least
> > in PVH mode. =20
>=20
> OK, it looks like this explanation, in shortened form, should land
> around this code... Or not... Please look below...
>=20
> > (Arguably any new code that depends on cmd_line *should* check it
> > for a NUL terminator. But I don't want to assume that all new code
> > *will* do so.)
> > =20
> > > > +        {
> > > > +          grub_strncpy ((char *)
> > > > grub_xen_start_page_addr->cmd_line,
> > > > +			(char *) pvh_start_info->cmdline_paddr,
> > > > +			GRUB_XEN_MAX_GUEST_CMDLINE);
> > > > +
> > > > +          if
> > > > (grub_xen_start_page_addr->cmd_line[GRUB_XEN_MAX_GUEST_CMDLINE
> > > > - 1] !=3D '\0') =20
> > >
> > > If you convince me this code is still needed then I am afraid that
> > > this is not what you meant here... =20
> >
> > grub_strncpy doesn't just NUL-terminate the command line, it also
> > fills the entire remainder of the buffer with NUL characters.
> > Therefore if =20
>=20
> I am afraid we are looking at different grub_strncpy() functions...

Crud. I was going off the semantics of `strncpy` documented in `man
3 stpncpy`. I see now that GRUB's implementation doesn't have the NUL
padding behavior. I'll take a closer look at all uses of grub_strncpy()
and make sure I'm not relying on that behavior anywhere else.

> > grub_strncpy NUL-terminated the copied string, the last character of
> > the buffer will always be NUL. This is a redundant check since the
> > code above goes to great lengths to avoid ever putting anything
> > non-NUL-terminated into the buffer, but I was under the impression
> > you wanted the check added just in case. I'm happy to remove it if
> > it's not desirable. =20
>=20
> I think we misunderstood each other. This code is redundant now...

Alright, will remove.

> [...]
>=20
> > > > +is_key_safe (char *key, grub_size_t len)
> > > > +{
> > > > +  grub_size_t i;
> > > > +
> > > > +  for (i =3D 0; i < len; i++)
> > > > +    {
> > > > +      if (! (grub_isalpha (key[i]) || key[i] =3D=3D '_')) =20
> > >
> > > Please drop space after "!"... =20
> >
> > Will change.
> > =20
> > > > +        return false;
> > > > +    } =20
> > >
> > > You can drop curly braces from here... =20
> >
> > Will change.
> >
> > (I initially kept this written the way it was though because the GNU
> > coding standards seemed to indicate I should keep the braces. "When
> > you have an if-else statement nested in another if statement, always
> > put braces around the if-else." [1] This isn't a nested if, but
> > it's an if within a for which is very similar.)
> >
> > Is there any recommended coding style documentation I should be
> > looking at other than the GNU coding standards and the GRUB coding
> > style guidelines? It seems I'm making an awful lot of style
> > mistakes and would like to avoid that going forward. =20
>=20
> Yes, it is but sadly it is not fully/properly/.. documented [1]...
>=20
> [...]
>=20
> > > > +  for (i =3D 0; i < GRUB_XEN_MAX_GUEST_CMDLINE; i++)
> > > > +    {
> > > > +      if (cmdline[i] =3D=3D '\0')
> > > > +        {
> > > > +          cmdline_valid =3D true;
> > > > +          break;
> > > > +        }
> > > > +    }
> > > > +
> > > > +  if (cmdline_valid =3D=3D false)
> > > > +    {
> > > > +      grub_error (GRUB_ERR_BAD_ARGUMENT,
> > > > +		  "command line from Xen is not
> > > > NUL-terminated");
> > > > +      grub_print_error (); =20
> > >
> > > grub_fatal()? =20
> >
> > That would probably be a bad idea here. We use (or, at least, will
> > use) grub_fatal() in grub_xen_setup_pvh() because if grub_strncpy()
> > doesn't NUL-terminate the string it copies, it indicates a bug in
> > GRUB (either in grub_strncpy, or more likely in the nearby
> > NUL-checking code). On the other hand, cmdline_valid may equal
> > false if we boot in PV mode and Xen incorrectly hands us a
> > non-NUL-terminated string. That's bad and prevents us from parsing
> > the command line safely, but I'd argue it shouldn't entirely block
> > boot. (Then again, maybe if it does block boot, that will make this
> > kind of theoretical Xen bug be much more noticeable and help it get
> > fixed quicker. If you'd prefer that we bail out entirely here, I'm
> > happy to change it.) =20
>=20
> As I said earlier, I would simply call grub_strncpy() in
> grub_xen_setup_pvh() without additional NUL-check there and fail if
> non-NUL-terminated string is detected here...

OK, I'll do that then. It will be of critical importance that if any
new code is introduced in GRUB in the future, that it does not assume
cmd_line is NUL-terminated. I'll add a comment to the appropriate
header so that future developers are aware of the danger.

> > > > +      goto cleanup_main;
> > > > +    }
> > > > +
> > > > +  cmdline_len =3D grub_strlen (cmdline);
> > > > +  for (i =3D 0; i < cmdline_len; i++)
> > > > +    {
> > > > +      current_char =3D cmdline[i];
> > > > +
> > > > +      /*
> > > > +       * If the previous character was a backslash, append the
> > > > current
> > > > +       * character to the word verbatim
> > > > +       */
> > > > +      if (splitter_state & SPLITTER_HIT_BACKSLASH)
> > > > +        {
> > > > +          splitter_state &=3D ~SPLITTER_HIT_BACKSLASH;
> > > > +          if (append_char_to_word (s, current_char, false) =3D=3D
> > > > false)
> > > > +            goto cleanup_main;
> > > > +          continue;
> > > > +        }
> > > > +
> > > > +      switch (current_char)
> > > > +        {
> > > > +        case '\\':
> > > > +          /* Backslashes escape arbitrary characters. */
> > > > +          splitter_state |=3D SPLITTER_HIT_BACKSLASH;
> > > > +          continue;
> > > > +
> > > > +        case '\'':
> > > > +          /*
> > > > +           * Single quotes suppress word splitting and double
> > > > quoting until
> > > > +           * the next single quote is encountered.
> > > > +           */
> > > > +          if (splitter_state & SPLITTER_IN_DOUBLE_QUOTES)
> > > > +            {
> > > > +              if (append_char_to_word (s, current_char, false)
> > > > =3D=3D false)
> > > > +                goto cleanup_main;
> > > > +              continue;
> > > > +            }
> > > > +
> > > > +          splitter_state ^=3D SPLITTER_IN_SINGLE_QUOTES;
> > > > +          continue;
> > > > +
> > > > +        case '"':
> > > > +          /*
> > > > +           * Double quotes suppress word splitting and single
> > > > quoting until
> > > > +           * the next double quote is encountered.
> > > > +           */
> > > > +          if (splitter_state & SPLITTER_IN_SINGLE_QUOTES)
> > > > +            {
> > > > +              if (append_char_to_word (s, current_char, false)
> > > > =3D=3D false)
> > > > +                goto cleanup_main;
> > > > +              continue;
> > > > +            }
> > > > +
> > > > +          splitter_state ^=3D SPLITTER_IN_DOUBLE_QUOTES;
> > > > +          continue;
> > > > +
> > > > +        case ' ':
> > > > +          /* Spaces separate words in the command line from
> > > > each other. */
> > > > +          if (splitter_state & SPLITTER_IN_SINGLE_QUOTES ||
> > > > +              splitter_state & SPLITTER_IN_DOUBLE_QUOTES)
> > > > +            {
> > > > +              if (append_char_to_word (s, current_char, false)
> > > > =3D=3D false)
> > > > +                goto cleanup_main;
> > > > +              continue;
> > > > +            }
> > > > +
> > > > +          if (append_word_to_list (s) =3D=3D false)
> > > > +            goto cleanup_main; =20
> > >
> > > I think this is not fully correct. You should not run
> > > append_word_to_list() until the closing quote. So, here you should
> > > have "else" for the first "if", i.e., "if (splitter_state & ..."
> > > and call append_word_to_list() for closing \" and \' above. =20
> >
> > What closing quote? If we're in quotes, the `if (splitter_state
> > &...` block will run. That block runs `continue`, restarting the
> > loop before we get to the `append_word_to_list (s)` call. If we hit
> > a closing quote, either the `case '\''` or the `case '"'` block
> > will be triggered, changing the splitter's state so that it knows
> > it's no longer within a quote block, and then the next space (or
> > the end of the string) will cause `append_word_to_list()` to be
> > called, adding the quoted word to the list. Even if this `continue`
> > changes to a `break` like suggested below, the logic and control
> > flow will remain the same.
> >
> > Calling `append_word_to_list()` for closing quotes would break the
> > splitter. I'm trying to implement splitting behavior similar to
> > Bash or GRUB's configuration language, both of which parse
> > `xen_grub_env_var=3D"abc def"ghi` into the variable `xen_grub_env_var`
> > with the value `abc defghi`. If we split on closing quotes too, the
> > input above will be parsed into two words, `xen_grub_env_var=3Dabc
> > def` and an extra word `ghi`, resulting in the environment variable
> > `xen_grub_env_var` being set to `abc def` and the `ghi` being lost
> > entirely. One could argue that this is reasonable behavior, but it
> > isn't consistent with the other splitting behavior in GRUB. =20
>=20
> OK, makes sense for me... Maybe you should mention somewhere in the
> code current splitter behavior...

Technically the behavior is documented in the comment immediately
before the splitter code, but the rationale isn't entirely explained,
so I'll add some extra info to the comment so it's more clear.

--
Aaron

> Daniel
>=20
> [1]
> https://www.gnu.org/software/grub/manual/grub-dev/grub-dev.html#Coding-st=
yle


--Sig_/xQ7TOZpPkPghI2PHTM1mjdI
Content-Type: application/pgp-signature
Content-Description: OpenPGP digital signature

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEEudh48PFXwyPDa0wGpwkWDXPHkQkFAmidD7gACgkQpwkWDXPH
kQnyhBAAwvsXTxsfKHiQBQYHOR4julB41R04DIBjTdF/dsVLVdoGbnu7RLX16PGc
mVGCoTv5pLLGXSS/fW2ubho7e+YqmnBsQJvMzw1pwLlC4SSky6qr6SMymmxAVbCU
WXH/olavwmsUPScSKibA7fvPhI3VI39VCCQLibidW9JJwLQIOjbsdDrkhdHin/3+
uRf0nDuML/EreHTl+o8s3Ze2H4hte7ecOrti3i9GDq9s9RifOoMAAvUNIFH8zLAI
BdtNlgqbqWtWruYFH6kAMM5ofmJhKfeQapeeB/vMZn7kP9GE4kpIe+EdLK7M52j2
32hUNtNZkjO6uYL7h7xTn7HTfr6d95075T6aIm+we1OwT70CWabGIMB4ZuJR12CB
F3lOEKD918I6R0luIMS7Gp9D5zpU0izNtu4jUb6toYeWIatR84Xu+mo0jn+IDnzS
997h4zcUUslFM/DopYAlpdBb+g9aiaMlXkg75PJE42Z+QlXUA/g3ZYxjWpX7rYgG
zuL0AEDOwH2TWyAHgH11IGr2tvftzAPbawDcP2R5JsjmKFevzoXQlYrNMmMBtUO5
K+yh2aRjM/Mm9JIZ4W9Ld1A0xEBXBQvEK5cZh+i7seXgBc1DUnJyc9i20mxtzGW/
5Mr3L1LroLd19blJiroHmeLJxndGA88ZNBa0nGbUjOvPxAX3w7E=
=jaIa
-----END PGP SIGNATURE-----

--Sig_/xQ7TOZpPkPghI2PHTM1mjdI--


--===============3497393597933522798==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============3497393597933522798==--

