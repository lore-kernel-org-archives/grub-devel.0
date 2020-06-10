Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jixVc-0006Ew-0o
	for mharc-grub-devel@gnu.org; Wed, 10 Jun 2020 05:59:00 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:53524)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chris.coulson@canonical.com>)
 id 1jixVb-0006Ep-9C
 for grub-devel@gnu.org; Wed, 10 Jun 2020 05:58:59 -0400
Received: from youngberry.canonical.com ([91.189.89.112]:42484)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_CBC_SHA1:128)
 (Exim 4.90_1) (envelope-from <chris.coulson@canonical.com>)
 id 1jixVa-0004hH-1q
 for grub-devel@gnu.org; Wed, 10 Jun 2020 05:58:59 -0400
Received: from 1.general.chrisccoulson.uk.vpn ([10.172.192.64])
 by youngberry.canonical.com with esmtpsa
 (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128) (Exim 4.86_2)
 (envelope-from <chris.coulson@canonical.com>)
 id 1jixVW-0007VM-LK; Wed, 10 Jun 2020 09:58:54 +0000
Subject: Re: [PATCH] disk/loopback: Don't verify loopback images
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <20200601130336.298101-1-chris.coulson@canonical.com>
 <CAEaD8JNLBRdm8E5gYtvbuCtM1YdSY7=0=2MG7TkgEasRO365HQ@mail.gmail.com>
 <CANBHLUiOMNc7MPXyxRCgBOtp5UZiV9QicH7QkP2Pxtqd7mCOfA@mail.gmail.com>
 <CAEaD8JNLmhhbeRiW4rBxMNOZPL4-ZnYqgEzZ+PQVZ6T2Wp80PA@mail.gmail.com>
Cc: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 Dimitri Ledkov <dimitri.ledkov@canonical.com>
From: Chris Coulson <chris.coulson@canonical.com>
Autocrypt: addr=chris.coulson@canonical.com; prefer-encrypt=mutual; keydata=
 mQENBEuL91wBCACynuMd5O98B8r0Gcip7vIJndjl8Gs4Ov+fIRsfiIxIgSXMQ+BES2a0iOfz
 kDGMCYn2DxgltNMsXHsiD2COahwiwKLBPfWiTHojmnSgWrPBR3MbDM/UUivojYfOX/MKRSh2
 ZeQX8SCuuEJuDWfz74G3aS7ygalkkPaRAjQCXDTDxYqokQKzadikxaIEZMK8p14IDYAqG5ho
 BGaa7Qsb2gl9XahjMkP5pbED1OJG7NLgN7V2/K+9gH9aZrxuFfeAAS9DntLe1B6/CVt4VBDJ
 lZH0O5HV9mmqMgTG/bF1KGWh0T3GurOhIjXUjKOPuvsQ61t1xye7jjHg9BP7AO4fbnh/ABEB
 AAG0K0NocmlzIENvdWxzb24gPGNocmlzLmNvdWxzb25AY2Fub25pY2FsLmNvbT6JAVIEEwEK
 ADwCGwMGCwkIBwMCBhUIAgkKCwQWAgMBAh4BAheAFiEERN//5MGgCOgyKeIFYR+97NWUbg8F
 Al7NCS0CGQEACgkQYR+97NWUbg/10QgAmgQK2p3mjS7Ps3CYAOq/WFY+0Q59AYzE1yeBcr/+
 2WDj3C2wiI1YY+F1P5Be6gd4JwdNznMPCxoaZ3yBNixG8xsBLgIDFZHH9IqVWUJpL7NxHeZa
 vUNM/oX6rs42bfju60ZyX2jrwTWwMVkOiXaeoDC+5R8ozBOxRt2n7zgUU/6z8TklVL7mRrRX
 xT5UiOqJDjh68b/UeNHNJ/OOsh+jJ20DEs/jF03GSNz7UgGHgXUPbevT5zmqvxKYQvGqgt+L
 K3orvgLR7GRADq2/S9zCZQMYA9ZaDnMOI8wF3/XLWLp2FpMmu2YaprQjrrJ8Caotuo0YCj6l
 KaaTy85Hvm6F+7kBDQRLi/dcAQgAykFD4OF7GOZ+oQAJJZn8MXfuoupRwY5K0s24rAHaYsBO
 /NmwM9ml/zBl9DLxWZrMkXB/35KhnO4H/VrFBdo482QA2gJSU5o/MNtbmlAJPuWOSEL8LsRk
 /CEmLIzcbV2P4cTLA43ggStNGY+WG1h2VRRQOKy+SSEUL77ISi0Krfq3udvzAV0MZyLonvUl
 7uHFPy+dou5+VNsRJw6WLtc8E8I2qAp7BYru1uvkNMHcki5K+3Nn3NKAYiA+2LZwG9ClTFl3
 9GxYfmkQn3y5RAgADXnkkb+tUhG8kEK2F5cfcnSu7e2jBy4IiTOsFTbFG/cSIwpoV6R7DZWv
 n0uSyukRlQARAQABiQEfBBgBAgAJBQJLi/dcAhsMAAoJEGEfvezVlG4Pj0QIAKBo/wpXzJdN
 J9bvPep/PjCxHCQTBHwh6ivujSvcd6EAzo7lEQJQ8CsrkntLSNtXugh+UJ9j7Z09vwhdr8JV
 elGFgIkdkzsNPqr9leis/hYcWb2GNZb9Im5K8g/MLO1GeHGrNkUuKlnVrWFXaoAA6c8krcs3
 ibgHtmd7toN92W3o2eLB5zAdYF6wcVMxdLCsJ7BM/xtS5Ii1Qg+5jBxN2ZmpvkEgaeuCyfqC
 VJUjpX7Xp5F/XxMj1TPqw/+4tWzHJwCqFXS2sT+HGJ7ehtDZZiDy6UuZV/L1c32DwH11cZ7r
 fnYVa5Av/6Y8XGzHFrZ1IIv5ucR4+jH1ZwdrQl2dbNQ=
Message-ID: <b2ba2a16-653b-efe7-ecb5-570c46d0d0b3@canonical.com>
Date: Wed, 10 Jun 2020 10:58:53 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.8.0
MIME-Version: 1.0
In-Reply-To: <CAEaD8JNLmhhbeRiW4rBxMNOZPL4-ZnYqgEzZ+PQVZ6T2Wp80PA@mail.gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature";
 boundary="mdqLfOaRz88YzNg2DHlQyH4R04HewAjHD"
Received-SPF: none client-ip=91.189.89.112;
 envelope-from=chris.coulson@canonical.com; helo=youngberry.canonical.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/06/10 05:43:27
X-ACL-Warn: Detected OS   = Linux 3.1-3.10
X-Spam_score_int: -68
X-Spam_score: -6.9
X-Spam_bar: ------
X-Spam_report: (-6.9 / 5.0 requ) BAYES_00=-1.9, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_HI=-5, RCVD_IN_MSPIKE_H3=-0.01, RCVD_IN_MSPIKE_WL=-0.01,
 SPF_HELO_NONE=0.001, SPF_NONE=0.001 autolearn=_AUTOLEARN
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 10 Jun 2020 09:58:59 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--mdqLfOaRz88YzNg2DHlQyH4R04HewAjHD
Content-Type: multipart/mixed; boundary="Sk9FwGqF2sIxAuakuz03njKxKZu4n2Rf4"

--Sk9FwGqF2sIxAuakuz03njKxKZu4n2Rf4
Content-Type: multipart/alternative;
 boundary="------------CC134D869BBA23DB8854B9E6"
Content-Language: en-US

This is a multi-part message in MIME format.
--------------CC134D869BBA23DB8854B9E6
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable



On 02/06/2020 13:53, Vladimir 'phcoder' Serbinenko wrote:
>
>
> On Tue, Jun 2, 2020, 13:21 Dimitri John Ledkov <xnox@ubuntu.com
> <mailto:xnox@ubuntu.com>> wrote:
>
>     On Tue, 2 Jun 2020 at 12:12, Vladimir 'phcoder' Serbinenko
>     <phcoder@gmail.com <mailto:phcoder@gmail.com>> wrote:
>     >
>     >
>     >
>     > On Mon, Jun 1, 2020, 15:21 Chris Coulson
>     <chris.coulson@canonical.com <mailto:chris.coulson@canonical.com>>
>     wrote:
>     >>
>     >> When a file is verified, the entire contents of the verified
>     file are
>     >> loaded in to memory and retained until the file handle is closed=
=2E A
>     >> consequence of this is that opening a loopback image can incur a=

>     >> significant memory cost.
>     >>
>     >> As loopback devices are just another disk implementation, don't
>     treat
>     >> loopback images any differently to physical disk images, and ski=
p
>     >> verification of them. Files opened from the filesystem within a
>     loopback
>     >> image will still be passed to verifier modules where required.
>     >>
>     >> Signed-off-by: Chris Coulson <chris.coulson@canonical.com
>     <mailto:chris.coulson@canonical.com>>
>     >> ---
>     >>=C2=A0 grub-core/disk/loopback.c | 3 ++-
>     >>=C2=A0 1 file changed, 2 insertions(+), 1 deletion(-)
>     >>
>     >> diff --git a/grub-core/disk/loopback.c b/grub-core/disk/loopback=
=2Ec
>     >> index cdf9123fa..01267e577 100644
>     >> --- a/grub-core/disk/loopback.c
>     >> +++ b/grub-core/disk/loopback.c
>     >> @@ -93,7 +93,8 @@ grub_cmd_loopback (grub_extcmd_context_t
>     ctxt, int argc, char **args)
>     >>=C2=A0 =C2=A0 =C2=A0 return grub_error (GRUB_ERR_BAD_ARGUMENT, N_=
("filename
>     expected"));
>     >>
>     >>=C2=A0 =C2=A0 file =3D grub_file_open (args[1], GRUB_FILE_TYPE_LO=
OPBACK
>     >> -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 | GRUB_FILE_TYPE_NO_DECOMPRESS);
>     >> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 | GRUB_FILE_TYPE_NO_DECOMPRESS |
>     >> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 GRUB_FILE_TYPE_SKIP_SIGNATURE);
>     >
>     > Maybe the verifier should rather decide to skip verification if
>     fuller type is loopback?
>
>     How would it be used then? For example, I imagine one can gpg sign =
the
>     .iso or a .squashfs and then assume everything inside it is trusted=

>     (even if things inside are not signed).
>     However, I don't believe any verifier works this way today, nor not=

>     sure it is desired versus signing individual things inside the
>     loopback device.
>
>     At the moment, without this patch, a lot of things break. It is com=
mon
>     to loopback mount .iso which currently eats all the RAM and machine=
s
>     crash with out of memory. (I.e. loopback mounting 2.5GB .iso).
>     Similarly it is common to use things like WUBI, where .raw image fi=
le
>     is loopback mounted from NTFS. If one is doing secureboot and tpm i=
s
>     present that again results in out of memory.
>
>     Taking the measurement / checksum / verifying the loopback device i=
s
>     not a problem, but keeping it all in RAM is. And imho trusting
>     unsigned things inside verified loopback device is dubious too.
>
>     So yeah, probably it's something that verifiers should be able to
>     decide upon and perform intelligently. But at the moment, the only
>     practical answer for all of them is to skip.
>
> GPG one can read the file in chunks and then keep in memory only hash
> of every chunk to prevent TOCTOU.
> But then the question is when is our makes sense versus signing
> individual files. I can see uses like signing squashfs.
> We probably need a "secure device" flag somewhere long term
>
>
Hi,

That's not how the GPG verifier works today though, is it?

It's not clear from this thread whether there is agreement on what the
approach should be - I don't mind making the verifier decide to skip
verification if that is preferred instead.

Many thanks
- Chris
>
>     --=20
>     Regards,
>
>     Dimitri.
>
>     _______________________________________________
>     Grub-devel mailing list
>     Grub-devel@gnu.org <mailto:Grub-devel@gnu.org>
>     https://lists.gnu.org/mailman/listinfo/grub-devel
>


--------------CC134D869BBA23DB8854B9E6
Content-Type: text/html; charset=utf-8
Content-Transfer-Encoding: quoted-printable

<html>
  <head>
    <meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3DUTF=
-8">
  </head>
  <body>
    <br>
    <br>
    <div class=3D"moz-cite-prefix">On 02/06/2020 13:53, Vladimir 'phcoder=
'
      Serbinenko wrote:<br>
    </div>
    <blockquote type=3D"cite"
cite=3D"mid:CAEaD8JNLmhhbeRiW4rBxMNOZPL4-ZnYqgEzZ+PQVZ6T2Wp80PA@mail.gmai=
l.com">
      <meta http-equiv=3D"content-type" content=3D"text/html; charset=3DU=
TF-8">
      <div dir=3D"auto">
        <div><br>
          <br>
          <div class=3D"gmail_quote">
            <div dir=3D"ltr" class=3D"gmail_attr">On Tue, Jun 2, 2020, 13=
:21
              Dimitri John Ledkov &lt;<a href=3D"mailto:xnox@ubuntu.com"
                moz-do-not-send=3D"true">xnox@ubuntu.com</a>&gt; wrote:<b=
r>
            </div>
            <blockquote class=3D"gmail_quote" style=3D"margin:0 0 0
              .8ex;border-left:1px #ccc solid;padding-left:1ex">On Tue,
              2 Jun 2020 at 12:12, Vladimir 'phcoder' Serbinenko<br>
              &lt;<a href=3D"mailto:phcoder@gmail.com" target=3D"_blank"
                rel=3D"noreferrer" moz-do-not-send=3D"true">phcoder@gmail=
=2Ecom</a>&gt;
              wrote:<br>
              &gt;<br>
              &gt;<br>
              &gt;<br>
              &gt; On Mon, Jun 1, 2020, 15:21 Chris Coulson &lt;<a
                href=3D"mailto:chris.coulson@canonical.com"
                target=3D"_blank" rel=3D"noreferrer" moz-do-not-send=3D"t=
rue">chris.coulson@canonical.com</a>&gt;
              wrote:<br>
              &gt;&gt;<br>
              &gt;&gt; When a file is verified, the entire contents of
              the verified file are<br>
              &gt;&gt; loaded in to memory and retained until the file
              handle is closed. A<br>
              &gt;&gt; consequence of this is that opening a loopback
              image can incur a<br>
              &gt;&gt; significant memory cost.<br>
              &gt;&gt;<br>
              &gt;&gt; As loopback devices are just another disk
              implementation, don't treat<br>
              &gt;&gt; loopback images any differently to physical disk
              images, and skip<br>
              &gt;&gt; verification of them. Files opened from the
              filesystem within a loopback<br>
              &gt;&gt; image will still be passed to verifier modules
              where required.<br>
              &gt;&gt;<br>
              &gt;&gt; Signed-off-by: Chris Coulson &lt;<a
                href=3D"mailto:chris.coulson@canonical.com"
                target=3D"_blank" rel=3D"noreferrer" moz-do-not-send=3D"t=
rue">chris.coulson@canonical.com</a>&gt;<br>
              &gt;&gt; ---<br>
              &gt;&gt;=C2=A0 grub-core/disk/loopback.c | 3 ++-<br>
              &gt;&gt;=C2=A0 1 file changed, 2 insertions(+), 1 deletion(=
-)<br>
              &gt;&gt;<br>
              &gt;&gt; diff --git a/grub-core/disk/loopback.c
              b/grub-core/disk/loopback.c<br>
              &gt;&gt; index cdf9123fa..01267e577 100644<br>
              &gt;&gt; --- a/grub-core/disk/loopback.c<br>
              &gt;&gt; +++ b/grub-core/disk/loopback.c<br>
              &gt;&gt; @@ -93,7 +93,8 @@ grub_cmd_loopback
              (grub_extcmd_context_t ctxt, int argc, char **args)<br>
              &gt;&gt;=C2=A0 =C2=A0 =C2=A0 return grub_error (GRUB_ERR_BA=
D_ARGUMENT,
              N_("filename expected"));<br>
              &gt;&gt;<br>
              &gt;&gt;=C2=A0 =C2=A0 file =3D grub_file_open (args[1],
              GRUB_FILE_TYPE_LOOPBACK<br>
              &gt;&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |
              GRUB_FILE_TYPE_NO_DECOMPRESS);<br>
              &gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |
              GRUB_FILE_TYPE_NO_DECOMPRESS |<br>
              &gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0
              GRUB_FILE_TYPE_SKIP_SIGNATURE);<br>
              &gt;<br>
              &gt; Maybe the verifier should rather decide to skip
              verification if fuller type is loopback?<br>
              <br>
              How would it be used then? For example, I imagine one can
              gpg sign the<br>
              .iso or a .squashfs and then assume everything inside it
              is trusted<br>
              (even if things inside are not signed).<br>
              However, I don't believe any verifier works this way
              today, nor not<br>
              sure it is desired versus signing individual things inside
              the<br>
              loopback device.<br>
              <br>
              At the moment, without this patch, a lot of things break.
              It is common<br>
              to loopback mount .iso which currently eats all the RAM
              and machines<br>
              crash with out of memory. (I.e. loopback mounting 2.5GB
              .iso).<br>
              Similarly it is common to use things like WUBI, where .raw
              image file<br>
              is loopback mounted from NTFS. If one is doing secureboot
              and tpm is<br>
              present that again results in out of memory.<br>
              <br>
              Taking the measurement / checksum / verifying the loopback
              device is<br>
              not a problem, but keeping it all in RAM is. And imho
              trusting<br>
              unsigned things inside verified loopback device is dubious
              too.<br>
              <br>
              So yeah, probably it's something that verifiers should be
              able to<br>
              decide upon and perform intelligently. But at the moment,
              the only<br>
              practical answer for all of them is to skip.<br>
            </blockquote>
          </div>
        </div>
        <div dir=3D"auto">GPG one can read the file in chunks and then
          keep in memory only hash of every chunk to prevent TOCTOU.</div=
>
        <div dir=3D"auto">But then the question is when is our makes sens=
e
          versus signing individual files. I can see uses like signing
          squashfs.</div>
        <div dir=3D"auto">We probably need a "secure device" flag
          somewhere long term</div>
        <div dir=3D"auto">
          <div class=3D"gmail_quote">
            <blockquote class=3D"gmail_quote" style=3D"margin:0 0 0
              .8ex;border-left:1px #ccc solid;padding-left:1ex">
              <br>
            </blockquote>
          </div>
        </div>
      </div>
    </blockquote>
    Hi,<br>
    <br>
    That's not how the GPG verifier works today though, is it?<br>
    <br>
    It's not clear from this thread whether there is agreement on what
    the approach should be - I don't mind making the verifier decide to
    skip verification if that is preferred instead.<br>
    <br>
    Many thanks<br>
    - Chris<br>
    <blockquote type=3D"cite"
cite=3D"mid:CAEaD8JNLmhhbeRiW4rBxMNOZPL4-ZnYqgEzZ+PQVZ6T2Wp80PA@mail.gmai=
l.com">
      <div dir=3D"auto">
        <div dir=3D"auto">
          <div class=3D"gmail_quote">
            <blockquote class=3D"gmail_quote" style=3D"margin:0 0 0
              .8ex;border-left:1px #ccc solid;padding-left:1ex">
              -- <br>
              Regards,<br>
              <br>
              Dimitri.<br>
              <br>
              _______________________________________________<br>
              Grub-devel mailing list<br>
              <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank"
                rel=3D"noreferrer" moz-do-not-send=3D"true">Grub-devel@gn=
u.org</a><br>
              <a
                href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel=
"
                rel=3D"noreferrer noreferrer" target=3D"_blank"
                moz-do-not-send=3D"true">https://lists.gnu.org/mailman/li=
stinfo/grub-devel</a><br>
            </blockquote>
          </div>
        </div>
      </div>
    </blockquote>
    <br>
  </body>
</html>

--------------CC134D869BBA23DB8854B9E6--

--Sk9FwGqF2sIxAuakuz03njKxKZu4n2Rf4--

--mdqLfOaRz88YzNg2DHlQyH4R04HewAjHD
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAEBCgAdFiEERN//5MGgCOgyKeIFYR+97NWUbg8FAl7grt0ACgkQYR+97NWU
bg8R/Af/WOruZ7NkIjJk4ancLoRR/gzYPJhaTc8PEvdhOUwKWjV25zx1w5MJBR8E
9gmwle1XQgP+Y1bWzITLd43wakIRwDBEEOv2afnnqZFoB2UnCjlYsDud50dBF/bn
Wd5eRPvl7zcvM1YysTyudt0hvUHTsKEGU79qUHPOzrPxhto5SsYxlyapeOEYzkpS
fQqljUu5bwVsqaX2x53jvshMIbdhl7binBk3ZwH/oPISkKtmSGrmJWyjhI8fWJRY
1uZATqa7KM/tx0SktYCwtTY7bgFVmKsGMODomEMwWErr6z23fDu0G7JCczhJit29
PFQsCsVH3Pf5JIwLv/ARsubsZRGrQQ==
=U3bW
-----END PGP SIGNATURE-----

--mdqLfOaRz88YzNg2DHlQyH4R04HewAjHD--

