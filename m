Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ofinv-0007vp-6R
	for mharc-grub-devel@gnu.org; Tue, 04 Oct 2022 10:21:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:54276)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <es20490446e@gmail.com>)
 id 1ofhyT-000512-WC
 for grub-devel@gnu.org; Tue, 04 Oct 2022 09:28:42 -0400
Received: from mail-yw1-x112d.google.com ([2607:f8b0:4864:20::112d]:40681)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <es20490446e@gmail.com>)
 id 1ofhyS-0000PU-6Y
 for grub-devel@gnu.org; Tue, 04 Oct 2022 09:28:41 -0400
Received: by mail-yw1-x112d.google.com with SMTP id
 00721157ae682-35ad0584879so40082157b3.7
 for <grub-devel@gnu.org>; Tue, 04 Oct 2022 06:28:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date; bh=+TbyTT+5tyjsHEQhydrk+PtUBhkAeoGFEJCfU/aFDPA=;
 b=Kn+7SXNj8lLVZdUYm9bNdqE/5OVfi+WExlfYkJCNsw+L43wb0W/S+RaWawPtNKqUdS
 xE/xL+ILtKTS0YEqPhW+vjEMR17yRJMcJsaG7R/rWjsZPSefDccJUv8jsgwU8vDOmnbF
 GOrIEusgkpneRJrhN7VkLi1ZX9Wmg7qtcuxqzuk4/g92LGXQxVhX5192VdKiwBzZSbve
 W2jGdHFEQ4Ok2jnCrcNPkkBNdkSxsaF+Wk4WKbUG5iNr3JCgz1bPHGP+vbl1B8xYlkSu
 me8SYHUhI8yGtDQa0I1wvMiWS7z2bjT7CEgBN34RVdXQ3kSELp+elLMSW9T2n6eXGqdg
 8d5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date;
 bh=+TbyTT+5tyjsHEQhydrk+PtUBhkAeoGFEJCfU/aFDPA=;
 b=zCJsC4srIGuzPS6dv36swqZglLPhiQLCmhgk0j3/6VREl3maiioeg+YCO5A0RaE2sM
 n+qSWHNZ2aQtow7CjuMB/Pv833TReljQLii9jxhAasi8JyhW2PM0MAHdtbgeUXoSXjZe
 IhacT4pUTWujZeWv6mGhdqoyJB9QZU5d3JNpANXcASBwovnr4/zCYQHJVKXNYFYEiu8n
 tycRYszf28yaA98bPoJMxHa+9KTGduxlF6UOdVP75B8SPU+mNaqr3GZYty57e7iItbWe
 hZmowoaJGij2vIO20xXSIiRXEXlr+13n/9q3s1RStwmGuUIC1O/duqT17bjQU2UVolKw
 KiiQ==
X-Gm-Message-State: ACrzQf0txPUvnaGwx90YEtU2CWAieb8mdjmP3h+9GjSY3XnDdrxqRgtG
 m+icyKKwDHUFSCFDQkVRMcGtmzJJboLu5Jqy6uoxYDJFoxGfQw==
X-Google-Smtp-Source: AMsMyM4UY3jk0kTiSQuS4VLBH9kdwyKF4lI0YJD7B7y/nteGm54SOWdRkgFminU78TEeqhONrWOoiQhBb4O+CoGtOWU=
X-Received: by 2002:a81:3845:0:b0:349:ff9c:b3b3 with SMTP id
 f66-20020a813845000000b00349ff9cb3b3mr25007812ywa.183.1664890118514; Tue, 04
 Oct 2022 06:28:38 -0700 (PDT)
MIME-Version: 1.0
From: Alberto Salvia Novella <es20490446e@gmail.com>
Date: Tue, 4 Oct 2022 15:28:27 +0200
Message-ID: <CAHJvkbvDwOgicxpz95Hemii3Vrerz5p+Vi==0pwzj65TA88Ttw@mail.gmail.com>
Subject: Automatically detecting empty configuration variables
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary="0000000000001aae5105ea3570b5"
Received-SPF: pass client-ip=2607:f8b0:4864:20::112d;
 envelope-from=es20490446e@gmail.com; helo=mail-yw1-x112d.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 04 Oct 2022 10:21:48 -0400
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
X-List-Received-Date: Tue, 04 Oct 2022 13:28:42 -0000

--0000000000001aae5105ea3570b5
Content-Type: text/plain; charset="UTF-8"

Greetings boyos!

I have developed a grub configuration file that, instead of asking the user
manually setting all the grub variables, it figures them out by itself
automatically.

The file looks like this:
https://pastebin.com/CUGHnckJ

I was wondering if that logic could be included in GRUB C code itself. As
if the configuration file misses a variable, GRUB assumes the variable
shall be guessed automatically as in that config file.

If you agree with this change, I can summit a patch.

--0000000000001aae5105ea3570b5
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Greetings boyos!<br></div><div><br></div><div>I have =
developed a grub configuration file that, instead of asking the user manual=
ly setting all the grub variables, it figures them out by itself automatica=
lly.</div><div><br></div><div>The file looks like this:</div><div><a href=
=3D"https://pastebin.com/CUGHnckJ">https://pastebin.com/CUGHnckJ</a></div><=
div><br></div><div>I was wondering if that logic could be included in GRUB =
C code itself. As if the configuration file misses a variable, GRUB assumes=
 the variable shall be guessed automatically as in that config file.</div><=
div><br></div><div>If you agree with this change, I can summit a patch.<br>=
</div></div>

--0000000000001aae5105ea3570b5--

