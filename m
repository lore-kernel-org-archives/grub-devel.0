Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mbUEj-0000RF-2h
	for mharc-grub-devel@gnu.org; Fri, 15 Oct 2021 16:55:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:38090)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1mbUEg-0000R3-S0
 for grub-devel@gnu.org; Fri, 15 Oct 2021 16:55:27 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124]:31673)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1mbUEe-00063P-Hb
 for grub-devel@gnu.org; Fri, 15 Oct 2021 16:55:25 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1634331322;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=XsbPjwFAydQN5vkEQajZ80Jo19cacyoHyOpSV2AO8to=;
 b=To9WFCWMb1JohgwAIHcxjcf11u/sup21aTfpXM5pvxfsPNmH2x5rhj4tKf43Ag7JzZrNRl
 vsptbDFFeGA+fLLDr9N9rNb3ua2CR5zagnq5ITuo2bs/CTxuZaJOWALJxnJLIzZ88CJYsI
 hlw6Zw+cMB99/XgGt6NVgxbnyUk+rXk=
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-564-Wn26cmEqOb-3I61hmErc-Q-1; Fri, 15 Oct 2021 16:55:21 -0400
X-MC-Unique: Wn26cmEqOb-3I61hmErc-Q-1
Received: by mail-qv1-f71.google.com with SMTP id
 gm12-20020a056214268c00b003830d91ceabso9227703qvb.19
 for <grub-devel@gnu.org>; Fri, 15 Oct 2021 13:55:21 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:in-reply-to:references:date
 :message-id:mime-version;
 bh=JzAl0z19vBMdy1mSJ3Nd0ipum9o1KUIfnB77Fem8eKY=;
 b=pQ2LS6dpSOpvG5pdGxweGcdSyxSCEoHrshz1DqYBQDw6ecfFF4XGv1jSKPH4Ls8BS2
 CO1haHSi3wqbp4QtkluX8qvYlGpFetITI9ptZc7EKQbvISd6MaEeOPW+hyZiD5b0qsbc
 N6HiGodcB0RuiEJkaY7q9vmlCGwcT562mvn59SZNf9eRWpLCjnN6y5ctbcJpsKeZQ6/5
 0hWd91lxzfdfk13TKbXOxXQRG62oy9KFXRwEZ50oxO0xshrAODMRugE14h4EyWspeUil
 8VVMSOOYC95BXezA0tO7WvboF2F5xd9lbDdeE6JxprSeEYkOVGOJuPanYrnE59+G+xGu
 ycag==
X-Gm-Message-State: AOAM533ovLeYJacdMMj5/oVJaasiinu4nMvmW811RyZYgR0Tefl6K6AM
 dnobSIfk9n33pCT69LyUTfxVoOMx8XNj/2EWlck9ZW/8GiF/cAJbxslz8n+tDfRE85gRsT2vC5X
 dSSx0Pd73gz0=
X-Received: by 2002:ac8:7c4b:: with SMTP id o11mr6114457qtv.394.1634331321076; 
 Fri, 15 Oct 2021 13:55:21 -0700 (PDT)
X-Google-Smtp-Source: ABdhPJy7AikmygR0tHlbn1Gtyk/Z112rqYXOPzRgssv2hHOG3eqH8yyPzjD3BjnpcpFpbNr8S6J5gQ==
X-Received: by 2002:ac8:7c4b:: with SMTP id o11mr6114436qtv.394.1634331320840; 
 Fri, 15 Oct 2021 13:55:20 -0700 (PDT)
Received: from localhost ([2601:184:4181:74c0:862e:5809:ed9e:e10e])
 by smtp.gmail.com with ESMTPSA id c8sm3612253qtb.9.2021.10.15.13.55.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 15 Oct 2021 13:55:20 -0700 (PDT)
From: Robbie Harwood <rharwood@redhat.com>
To: development@efficientek.com
Cc: The development of GNU GRUB <grub-devel@gnu.org>, Peter Jones
 <pjones@redhat.com>
Subject: Re: [PATCH 2/2] Make a "gdb" dprintf that tells us load addresses.
In-Reply-To: <20211015152455.0ca5412e@crass-HP-ZBook-15-G2>
References: <20211011184843.137930-1-rharwood@redhat.com>
 <20211011184843.137930-3-rharwood@redhat.com>
 <20211012012916.2ebf5e6f@crass-HP-ZBook-15-G2>
 <jlg1r4nzg72.fsf@redhat.com>
 <20211015152455.0ca5412e@crass-HP-ZBook-15-G2>
Date: Fri, 15 Oct 2021 16:55:17 -0400
Message-ID: <jlgczo6f1oq.fsf@redhat.com>
MIME-Version: 1.0
Authentication-Results: relay.mimecast.com;
 auth=pass smtp.auth=CUSA124A263 smtp.mailfrom=rharwood@redhat.com
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: multipart/signed; boundary="=-=-=";
 micalg=pgp-sha512; protocol="application/pgp-signature"
Received-SPF: pass client-ip=170.10.133.124; envelope-from=rharwood@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -28
X-Spam_score: -2.9
X-Spam_bar: --
X-Spam_report: (-2.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.049,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Fri, 15 Oct 2021 20:55:27 -0000

--=-=-=
Content-Type: text/plain
Content-Transfer-Encoding: quoted-printable

Glenn Washburn <development@efficientek.com> writes:

> Robbie Harwood <rharwood@redhat.com> wrote:
>> Glenn Washburn <development@efficientek.com> writes:
>>=20
>>> I don't agree with suppressing file:line for debug output. I have
>>> some changes in the pipeline which will allow selectively disabling
>>> conditions when also using "debug=3Dall". Suppressing file:line makes
>>> it harder to figure out where the debug output is coming from to
>>> find the condition to disable it.
>>=20
>> Grep for add-symbol-file or /usr/lib/debug etc. will get there.
>
> I'm not following. Are you suggesting grepping for "add-symbol-file"
> in the source? If so, I don't find that an acceptable answer to the
> sysadmin trying to figure out hwo to disable that log message.

I don't understand your target audience - they have access to the
source, but can't search it?  Do I have that right?

If so, it seems unlikely that we're going to agree.

Be well,
--Robbie

--=-=-=
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQJIBAEBCgAyFiEEA5qc6hnelQjDaHWqJTL5F2qVpEIFAmFp6rUUHHJoYXJ3b29k
QHJlZGhhdC5jb20ACgkQJTL5F2qVpEI+SA/5AZwCXfusE+S7SkK1NdyXX4iMLdIp
HaocGS9/l17l6Y6Bqo54kwoJeZJfvoi06K2BYJEqhBSbXgVLkNgkX7wOI++MlA4z
UApOAa62czbkYfx4KAxEm3byOaCvfAAuA0xesSg0T9Fwbi+QBMhApVfXoqEEkQL8
/XfNv0QUsxfnU3lZ7zUEPyQPHaakA6fxnW3X4qDB9YtR6ZvSBqqBSBL7VObuhnBl
kdoo8NIqkCt0dFpGJrpvM4j1o86/vbCKePZIKxqeJrZC6no/VezXPBO0r1cf7afQ
kYTewhxuxJbksayQzbOKmZnvA2SH56LBnICOrIJ+78vrQaqU1qP1XUcptYpBuVB+
gXlsT/ZsGvbGDY8L0cr0fCQWThLT/K/X6zj2gJOd+nntcssYVZd/Qbqrd2sG0pZB
Mspf3IWUq+XNuYk6dway4bzQECBZV9QyPu3mk8OshydZo46iLwZdLjZjX84tqX8g
XDRyszWbnj/8bwV9NOY5sfYMCIzWLM3qUcizuSCIZKm377cVGCIxvHA/y7bimS2Y
uzNWGDHDBCRXoN2+w/9Z7Bukn9JrZ5sjuCtaYzk+d30HWkwaisGIUZLKB95/SORl
Rj1G1BksllojXr6eikP+5PkBkqbHSF0l+fEaLyOnNxAz2+2mPz/cMCt+gfIc+tpY
wN/yRWqjhBR1d94=
=eHyl
-----END PGP SIGNATURE-----
--=-=-=--


