Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 48C5FCA0EEB
	for <grub-devel@archiver.kernel.org>; Thu, 21 Aug 2025 15:41:17 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1up7PL-0006id-V0; Thu, 21 Aug 2025 11:40:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1up7PJ-0006gS-9P
 for grub-devel@gnu.org; Thu, 21 Aug 2025 11:40:53 -0400
Received: from mail-lf1-x129.google.com ([2a00:1450:4864:20::129])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1up7PG-0006wJ-Ow
 for grub-devel@gnu.org; Thu, 21 Aug 2025 11:40:53 -0400
Received: by mail-lf1-x129.google.com with SMTP id
 2adb3069b0e04-55ce526627dso1143136e87.3
 for <grub-devel@gnu.org>; Thu, 21 Aug 2025 08:40:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1755790843; x=1756395643; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=SNP1nfvuxZDCiHvAoO505AdSF3kByBGjPJxSbXYbFbI=;
 b=Z6fkpkIktRBl5iCeGxLfF0K60Ueo8IaQ1E1+kfi1tzfTzpkQBUE5wl56nZlDKLwCIG
 Gp7wEo1IOggTaly4s+LCmOjxnv4uzem1jYQq/GyP3qVnQGbdNRA3FmxISnalQAhqLI4/
 Wfme50LI/dpJxS1+NOjD507WjytuEIuINjSUjhXv+iz5aApbVIAddGAcPJD5Zwe4E4Rf
 qLh0Z0oQ+HeexM814ewXuRDPkTTafvyEXJHj9V+DHKKttXwmnW67E3zluVKD/yfcITPD
 j1nJrkhoWY09K09TqTtPfFjgQoPAAsGBYPLBmQQbd7gsbIBTe67AIS/iTGjfZhKnqZeI
 C1ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1755790843; x=1756395643;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=SNP1nfvuxZDCiHvAoO505AdSF3kByBGjPJxSbXYbFbI=;
 b=pNx4ktOWzxb/xQKe7zeVbOVyCWdX1jolVXEdGAJOsVZLem9m/kr+fc4h1WaCDaYdvM
 7Oa7epAp8A/OfFYIMt/8hych3qv5ebSJGBCK/fAEtXCuz/u7zz/eeX3uS85QLnql3T7z
 UDABvUfy+qbJDK4Cfrcm9qffHGRisekaUJmvf9VyoDgrt1MzV7fd/lr83vqRhiXbVUMc
 2fArI3+Iv6KGKBN2Qt2jBmBpWF9DA2qqwn4S3P25npDsNfgaBGPUdoIBn4sEB+ZqcJza
 Gd1M091dGduQsaHtvmZiJPLPaLTh5uqc8g73nJ/Q/fVsvAOwswWo6Kv7U7n0mn/q/gi8
 kPZA==
X-Forwarded-Encrypted: i=1;
 AJvYcCUxKNg+LPQwe0j0Z2aHLnNUZwQBcDNUg5KwghKhEvPenwgoxhXRDHPEF83paw799FFjpPqfUif4ckmr@gnu.org
X-Gm-Message-State: AOJu0YzKNt1goL6nxScD32rlc0k6bcngMIPWKgksfHDEe5XMRFScrO6Z
 XVhkhIUGFKllJTpf2/z8wW1JnY1U3f8so8f5MajqJ7CmkvYyMeSbhutlm/SfVUube93Q1zl/hZC
 PeF32nABFiALCFJ9Nt/1B1XcxYmdOtyWVcRn/tTg=
X-Gm-Gg: ASbGncvuS+qcIsjLhli5VGuEIT2MX+EyH32bUjhyIzVrVBKbtgE7UndKTrkN7OhhyYV
 hKwSpyA6n1z62PF050xuvg4aA3/fZUPzW6OzkHziTrIvl9VRXKj5r1s6JwNjLovbi+K+5pXf4Kl
 xLkWyaKDge6l79sfJtJUvJhfgley/KAGn97lIyTiC1mFjTR6wN5VHmCZNUXZM0IqKVeH+u8+I7l
 zfNJ04=
X-Google-Smtp-Source: AGHT+IFNGPuUjylqMzdDfbPbQ6AE4lPWuAPV6wm3lSdapwXVpnfEC4p2wfw98I0/RmZ4FtLIzdOT7AExzVeIGHMEUFI=
X-Received: by 2002:a2e:be0a:0:b0:332:45e8:3aca with SMTP id
 38308e7fff4ca-33549ebbffcmr9615581fa.19.1755790843340; Thu, 21 Aug 2025
 08:40:43 -0700 (PDT)
MIME-Version: 1.0
References: <20250806071630.23984-1-glin@suse.com>
 <20250806071630.23984-2-glin@suse.com>
 <CAEaD8JO8HLqSOKyyHHf69r0LO1w+C-eTAs-V1b-_vJ_is9Wodw@mail.gmail.com>
In-Reply-To: <CAEaD8JO8HLqSOKyyHHf69r0LO1w+C-eTAs-V1b-_vJ_is9Wodw@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 21 Aug 2025 18:40:32 +0300
X-Gm-Features: Ac12FXwWtvQ5Y34Lgp6YKmibsitd_eLNqPDhkA3Ur8CkpK2l-yYbOCY2aqr4POI
Message-ID: <CAEaD8JOoZ0M+9iu_H7Q4U9QyQg2nGbY8rw_BgOBbmP1em1cyRw@mail.gmail.com>
Subject: Re: [PATCH v2 1/9] util/import_gcry: Import kdf.c for Argon2
To: Gary Lin <glin@suse.com>, The development of GRUB 2 <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::129;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x129.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
Content-Type: multipart/mixed; boundary="===============2697178453154258022=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============2697178453154258022==
Content-Type: multipart/alternative; boundary="000000000000846d7d063ce1e9d4"

--000000000000846d7d063ce1e9d4
Content-Type: text/plain; charset="UTF-8"

>
>

Few comments, otherwise looks good
>
>>
>>
>> Signed-off-by: Gary Lin <glin@suse.com>
>> ---
>>  util/import_gcry.py | 28 ++++++++++++++++++++++++++--
>>  1 file changed, 26 insertions(+), 2 deletions(-)
>>
>> diff --git a/util/import_gcry.py b/util/import_gcry.py
>> index 086bde77c..5b24e4041 100644
>> --- a/util/import_gcry.py
>> +++ b/util/import_gcry.py
>> @@ -146,7 +146,7 @@ with codecs.open (os.path.join (cipher_dir_out,
>> "crypto.lst"), "w", "utf-8") as
>>              chlog = "%s%s: Removed\n" % (chlog, chlognew)
>>              continue
>>          # TODO: Support KDF
>>
> Please update the comment
>
>> -        if re.match (r"(kdf\.c|scrypt\.c)$", cipher_file):
>> +        if re.match (r"(scrypt\.c)$", cipher_file):
>>              chlog = "%s%s: Removed\n" % (chlog, chlognew)
>>              continue
>>          # TODO: Support chacha20 and poly1305
>> @@ -313,6 +313,16 @@ with codecs.open (os.path.join (cipher_dir_out,
>> "crypto.lst"), "w", "utf-8") as
>>                                  chlognew = "%s %s" % (chlognew, chmsg)
>>                                  nch = True
>>                              continue
>> +                        elif re.match
>> ("_gcry_kdf_selftest|check_one|_gcry_kdf_pkdf2|_gcry_kdf_derive|openpgp_s2k|ballon_context_size|balloon_*|prng_aes_*|onestep_kdf_*|hkdf_*|x963_kdf_*",
>> line) is not None and cipher_file == "kdf.c":
>>
> Here should be a new Todo for supporting other KDF.
>
> +                            skip = 1
>> +                            fname = re.match ("[a-zA-Z0-9_]*",
>> line).group ()
>> +                            chmsg = "(%s): Removed." % fname
>> +                            if nch:
>> +                                chlognew = "%s\n       %s" % (chlognew,
>> chmsg)
>> +                            else:
>> +                                chlognew = "%s %s" % (chlognew, chmsg)
>> +                                nch = True
>> +                            continue
>>                          else:
>>                              fw.write (holdline)
>>                      m = re.match ("# *include <(.*)>", line)
>> @@ -439,7 +449,7 @@ with codecs.open (os.path.join (cipher_dir_out,
>> "crypto.lst"), "w", "utf-8") as
>>                              nch = True
>>                          continue
>>
>> -                    m = re.match (r"((static )?const char( |)\*|static
>> const gcry_md_spec_t \*|(static )?gpg_err_code_t|gpg_error_t|void|(static
>> )?int|(static )?unsigned int|(static )?gcry_err_code_t|static
>> gcry_mpi_t|static void|void|static elliptic_curve_t) *$", line)
>> +                    m = re.match (r"((static )?const char( |)\*|static
>> const gcry_md_spec_t \*|(static )?gpg_err_code_t|gpg_error_t|void|(static
>> )?int|(static )?unsigned int|(static )?gcry_err_code_t|static
>> gcry_mpi_t|static void|void|static elliptic_curve_t|static u64|static
>> size_t) *$", line)
>>                      if not m is None:
>>                          hold = True
>>                          holdline = line
>> @@ -575,6 +585,20 @@ with codecs.open (os.path.join (cipher_dir_out,
>> "crypto.lst"), "w", "utf-8") as
>>                      conf.write ("};\n\n")
>>                      if nch:
>>                          chlog = "%s%s\n" % (chlog, chlognew)
>> +                elif cipher_file == "kdf.c":
>> +                    modfiles = ["kdf.c"]
>> +                    if modname in extra_files:
>> +                        modfiles += extra_files[modname]
>> +                    conf.write ("module = {\n")
>> +                    conf.write ("  name = %s;\n" % modname)
>> +                    for src in modfiles:
>> +                        conf.write ("  common =
>> lib/libgcrypt-grub/cipher/%s;\n" % src)
>> +                        confutil.write ("  common =
>> grub-core/lib/libgcrypt-grub/cipher/%s;\n" % src)
>> +                    conf.write ("  cflags = '$(CFLAGS_GCRY)';\n")
>> +                    conf.write ("  cppflags = '$(CPPFLAGS_GCRY)';\n")
>> +                    conf.write ("};\n\n")
>> +                    if nch:
>> +                        chlog = "%s%s\n" % (chlog, chlognew)
>>                  elif isc and cipher_file not in extra_files_list:
>>                      print ("WARNING: C file isn't a module: %s" %
>> cipher_file)
>>                      os.remove (outfile)
>> --
>> 2.43.0
>>
>> Regards
> Vladimir 'phcoder' Serbinenko
>

--000000000000846d7d063ce1e9d4
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><div class=3D"gmail_quote gmail_quote_container"><bl=
ockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #=
ccc solid;padding-left:1ex"><div dir=3D"auto"><div><div></div></div></div><=
/blockquote></div></div><div dir=3D"auto"><br></div><div dir=3D"auto"><div =
class=3D"gmail_quote gmail_quote_container"><blockquote class=3D"gmail_quot=
e" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">=
<div dir=3D"auto"><div><div></div></div></div></blockquote></div></div><div=
 dir=3D"auto"><br></div><div dir=3D"auto"><div class=3D"gmail_quote gmail_q=
uote_container"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8e=
x;border-left:1px #ccc solid;padding-left:1ex"><div dir=3D"auto"><div><div>=
Few comments, otherwise looks good</div><div class=3D"gmail_quote"><blockqu=
ote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc s=
olid;padding-left:1ex"><br>
<br>
Signed-off-by: Gary Lin &lt;<a href=3D"mailto:glin@suse.com" rel=3D"norefer=
rer noreferrer noreferrer" target=3D"_blank">glin@suse.com</a>&gt;<br>
---<br>
=C2=A0util/import_gcry.py | 28 ++++++++++++++++++++++++++--<br>
=C2=A01 file changed, 26 insertions(+), 2 deletions(-)<br>
<br>
diff --git a/util/import_gcry.py b/util/import_gcry.py<br>
index 086bde77c..5b24e4041 100644<br>
--- a/util/import_gcry.py<br>
+++ b/util/import_gcry.py<br>
@@ -146,7 +146,7 @@ with codecs.open (os.path.join (cipher_dir_out, &quot;c=
rypto.lst&quot;), &quot;w&quot;, &quot;utf-8&quot;) as<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0chlog =3D &quot;%s%s: Remov=
ed\n&quot; % (chlog, chlognew)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0continue<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0# TODO: Support KDF<br></blockquote></div=
></div><div dir=3D"auto">Please update the comment</div><div dir=3D"auto"><=
div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margin=
:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 if re.match (r&quot;(kdf\.c|scrypt\.c)$&quot;,=
 cipher_file):<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 if re.match (r&quot;(scrypt\.c)$&quot;, cipher=
_file):<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0chlog =3D &quot;%s%s: Remov=
ed\n&quot; % (chlog, chlognew)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0continue<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0# TODO: Support chacha20 and poly1305<br>
@@ -313,6 +313,16 @@ with codecs.open (os.path.join (cipher_dir_out, &quot;=
crypto.lst&quot;), &quot;w&quot;, &quot;utf-8&quot;) as<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0chlognew =3D &quot;%s %s&quot;=
 % (chlognew, chmsg)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0nch =3D True<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0continue<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 elif re.match (&quot;_gcry_kdf_selftest|check_one|_gcry_kdf_pkdf=
2|_gcry_kdf_derive|openpgp_s2k|ballon_context_size|balloon_*|prng_aes_*|one=
step_kdf_*|hkdf_*|x963_kdf_*&quot;, line) is not None and cipher_file =3D=
=3D &quot;kdf.c&quot;:<br></blockquote></div></div><div dir=3D"auto">Here s=
hould be a new Todo for supporting other KDF.</div><div dir=3D"auto"><br></=
div><div dir=3D"auto"><div class=3D"gmail_quote"><blockquote class=3D"gmail=
_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:=
1ex">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 skip =3D 1<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 fname =3D re.match (&quot;[a-zA-Z0-9_]*&quot;, lin=
e).group ()<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 chmsg =3D &quot;(%s): Removed.&quot; % fname<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 if nch:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 chlognew =3D &quot;%s\n=C2=A0 =C2=A0=
 =C2=A0 =C2=A0%s&quot; % (chlognew, chmsg)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 else:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 chlognew =3D &quot;%s %s&quot; % (ch=
lognew, chmsg)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 nch =3D True<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 continue<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0else:<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0fw.write (holdline)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0m =3D re.match (&quot;# *include &lt;(.*)&gt;&quot;, line)<br>
@@ -439,7 +449,7 @@ with codecs.open (os.path.join (cipher_dir_out, &quot;c=
rypto.lst&quot;), &quot;w&quot;, &quot;utf-8&quot;) as<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0nch =3D True<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0continue<br>
<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 m =
=3D re.match (r&quot;((static )?const char( |)\*|static const gcry_md_spec_=
t \*|(static )?gpg_err_code_t|gpg_error_t|void|(static )?int|(static )?unsi=
gned int|(static )?gcry_err_code_t|static gcry_mpi_t|static void|void|stati=
c elliptic_curve_t) *$&quot;, line)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 m =
=3D re.match (r&quot;((static )?const char( |)\*|static const gcry_md_spec_=
t \*|(static )?gpg_err_code_t|gpg_error_t|void|(static )?int|(static )?unsi=
gned int|(static )?gcry_err_code_t|static gcry_mpi_t|static void|void|stati=
c elliptic_curve_t|static u64|static size_t) *$&quot;, line)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0if not m is None:<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0hold =3D True<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0holdline =3D line<br>
@@ -575,6 +585,20 @@ with codecs.open (os.path.join (cipher_dir_out, &quot;=
crypto.lst&quot;), &quot;w&quot;, &quot;utf-8&quot;) as<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0conf.write (&quot;};\n\n&quot;)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0if nch:<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0chlog =3D &quot;%s%s\n&quot; % (chlog, chlognew)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 elif cipher_file =
=3D=3D &quot;kdf.c&quot;:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 modf=
iles =3D [&quot;kdf.c&quot;]<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if m=
odname in extra_files:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 modfiles +=3D extra_files[modname]<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 conf=
.write (&quot;module =3D {\n&quot;)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 conf=
.write (&quot;=C2=A0 name =3D %s;\n&quot; % modname)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 for =
src in modfiles:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 conf.write (&quot;=C2=A0 common =3D lib/libgcrypt-grub/cipher/%s=
;\n&quot; % src)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 confutil.write (&quot;=C2=A0 common =3D grub-core/lib/libgcrypt-=
grub/cipher/%s;\n&quot; % src)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 conf=
.write (&quot;=C2=A0 cflags =3D &#39;$(CFLAGS_GCRY)&#39;;\n&quot;)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 conf=
.write (&quot;=C2=A0 cppflags =3D &#39;$(CPPFLAGS_GCRY)&#39;;\n&quot;)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 conf=
.write (&quot;};\n\n&quot;)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if n=
ch:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 chlog =3D &quot;%s%s\n&quot; % (chlog, chlognew)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0elif isc and =
cipher_file not in extra_files_list:<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0print (&quot;WARNING: C file isn&#39;t a module: %s&quot; % cipher_file)=
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0os.remove (outfile)<br>
-- <br>
2.43.0<br>
<br>
</blockquote></div></div><div data-smartmail=3D"gmail_signature">Regards<br=
>Vladimir &#39;phcoder&#39; Serbinenko<br></div></div>
</blockquote></div></div></div>

--000000000000846d7d063ce1e9d4--


--===============2697178453154258022==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============2697178453154258022==--

