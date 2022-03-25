Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nXqbK-0007rt-9b
	for mharc-grub-devel@gnu.org; Fri, 25 Mar 2022 16:32:02 -0400
Received: from eggs.gnu.org ([209.51.188.92]:49266)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1nXqbH-0007rP-76
 for grub-devel@gnu.org; Fri, 25 Mar 2022 16:32:01 -0400
Received: from [2a00:1450:4864:20::635] (port=33686
 helo=mail-ej1-x635.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1nXqbF-0005rV-6h
 for grub-devel@gnu.org; Fri, 25 Mar 2022 16:31:58 -0400
Received: by mail-ej1-x635.google.com with SMTP id pv16so17602144ejb.0
 for <grub-devel@gnu.org>; Fri, 25 Mar 2022 13:31:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=Qobu6mOYESUv3P5zsej2xE+aSw+Z0MS4G4OWw/6InWU=;
 b=L+QC5dWtekablhRl9Y2PuqZJoOlUXz9mh9A3kLsv0wXdwrwvINwVyCCaugk2Kzkhwk
 fqMTT44JaVfz6vQdokNhPQ+YY66Fo9yxJY3yVs+sVPah4QVRsS2QOXzPqdMEsoPfB6bW
 NxXEAkG4Ts0ngLwaYG0b4X4+/pTEBE8l7hu8OL6/ITB1c1mMfjk+06T2I6l0sJlszKFG
 tz8hrQc1K670B8RUHuXG7y0Ff1JiekKQRmwPyBnOVwmxW4YRis/z2cxl+1z3E7ervwib
 mVnFs+v81+Tvvd30LFtCPuIGHPsq1HFV2+fzylx12pYDy66kY4To52lFk3FzoPh0XLP7
 mG/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=Qobu6mOYESUv3P5zsej2xE+aSw+Z0MS4G4OWw/6InWU=;
 b=6NGaa7sFJKTJivLvcjA+VwWs3W0kBNLyvdqbiXqZki049S7q29/yCDjfMxfDId0EEl
 r8vAvcky0jJq+buakDwSuOx65T3Cg+o04Ie+adyzJO/KVz9sl/fKVuNDkxmSHZsL7zix
 E5s1Ka/F/BJZ/9gRsvOJ8iuY8Nl1B9qaTkuNIdsW/qjMteYz0uA+ubEStzgM7+Bsxboh
 R/gMFftb49fvXovhWVvWm4buMYqLfS9wDeWnx7kkwJkSvHWFuHpBV7s+9bI8svL2/KkE
 KmI/IyFQg5AWVV1L9wSxP8ZI9cmdbPZdCze/Wopcs23DepYJtByFxt8ZBBetxSfvvt0n
 N9kw==
X-Gm-Message-State: AOAM5311fjvOLkFphi5DDZJm9+lfIb7wy3WXPoGu7gvuzhdaJXIlTUa6
 l3SG2qCnwoDyj9T+9fbve+wduYodHV2KcjE3xxysfHyfBR4=
X-Google-Smtp-Source: ABdhPJzL104f9YWpBUpu9x9cJrz+GZgEikaVtXZ4e6DIsrTz9QDLER8Yq+wy3D8gHLUDY5asRxHF/RsCUug+iRzx8oo=
X-Received: by 2002:a17:906:a057:b0:6cf:2736:ba65 with SMTP id
 bg23-20020a170906a05700b006cf2736ba65mr13392122ejb.171.1648240315154; Fri, 25
 Mar 2022 13:31:55 -0700 (PDT)
MIME-Version: 1.0
References: <CAJCQCtQFFYgrNy2yO8b3qm0F0cvKsUjojhz00GwmYeCABmEkfw@mail.gmail.com>
 <CAJCQCtTRRxu+WWv_6KXXDhO-tzW27Tc+09fi0ocPEaG-wRd+wg@mail.gmail.com>
In-Reply-To: <CAJCQCtTRRxu+WWv_6KXXDhO-tzW27Tc+09fi0ocPEaG-wRd+wg@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 25 Mar 2022 21:31:43 +0100
Message-ID: <CAEaD8JPum1h2bFVZrVrRykUetCAtc9bLW3N9m1Q2Q_G_0kt8oQ@mail.gmail.com>
Subject: Re: How to boot Windows when Bitlocker enabled with key sealed in TPM
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2a00:1450:4864:20::635
 (failed)
Received-SPF: pass client-ip=2a00:1450:4864:20::635;
 envelope-from=phcoder@gmail.com; helo=mail-ej1-x635.google.com
X-Spam_score_int: -6
X-Spam_score: -0.7
X-Spam_bar: /
X-Spam_report: (-0.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 PDS_HP_HELO_NORDNS=0.659, RCVD_IN_DNSWL_NONE=-0.0001, RDNS_NONE=0.793,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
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
X-List-Received-Date: Fri, 25 Mar 2022 20:32:01 -0000

On Fri, Mar 25, 2022 at 9:14 PM Chris Murphy <lists@colorremedies.com> wrote:
>
> For all practical purposes, this is functionally the end to dual boot
> in GRUB, if there is no work around, e.g. bootnext. Is that the
> direction GRUB maintainers want to go in?
Why don't you just update TPM with new values? Then it will get
unsealed when booted through GRUB
>
> --
> Chris Murphy
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel



-- 
Regards
Vladimir 'phcoder' Serbinenko

