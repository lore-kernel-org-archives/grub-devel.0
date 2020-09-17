Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kIuj9-00068z-09
	for mharc-grub-devel@gnu.org; Thu, 17 Sep 2020 10:17:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:41594)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <florian.laroche@googlemail.com>)
 id 1kIuj1-000679-DV
 for grub-devel@gnu.org; Thu, 17 Sep 2020 10:17:27 -0400
Received: from mail-pf1-x42d.google.com ([2607:f8b0:4864:20::42d]:40007)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <florian.laroche@googlemail.com>)
 id 1kIuiz-0002fG-7W
 for grub-devel@gnu.org; Thu, 17 Sep 2020 10:17:27 -0400
Received: by mail-pf1-x42d.google.com with SMTP id x123so1296762pfc.7
 for <grub-devel@gnu.org>; Thu, 17 Sep 2020 07:17:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc; bh=rM4J3yOLHx0XyxvEMy2smfaHe0KbO4ovqU1cc4/6Sjg=;
 b=LsZXNg34WOggmYEE+cF0Aw6kwlXa8cJjHg77d75cu+iLTgIuQpPNWG5WLnJ9q947VD
 yILDKQ3pH2CoKTyQtmhzdjpAO3n62g0jOl5AmSBY7Oc/g9OHudDIWpIGHuXrtcVPIxRZ
 CCvIpT4uyhWq4Euit334D+vfuObGU9/CZHU+5VxwyxcS8+cIYMVztJhlFRyEzVqSvVXy
 QuamMEiXzvt4Iw0+4KTTBEcuNuyuz0XmoHsW+ElGm74kzXB4S3kKzBDu1DKl6qn6Qfzu
 q2VtVLE5+kvXun3sSGjcFDX4u2orlOafVvbospNqX/pGO0Qz0gReqVZhSVMVvHdXTOuF
 LiWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=rM4J3yOLHx0XyxvEMy2smfaHe0KbO4ovqU1cc4/6Sjg=;
 b=qeuyOMhkPMT12rDQg0lZDZ7zW/uYXhIpzozZL4FxIQWzRHMu3ZY6/OgF+iyKRbSUel
 UiGmadndfBi80hnuvrQesJ4GBr/cy7KVNpHskHnfjrhE+g3encvQjL4PxlMw+jG4PvUA
 B+eylWqcFKepiiL4w1Oc78LA829L3yQccDjWvDP8nv3JwEFY4JR9Xelwbwdw5k+ao/Jj
 ZewwV5Q+DCu6QvXSnRXzUIx8wq/vte5e2hUdJc8wt9+UoRSqutuFrETWKTYma3ddHdES
 MaAenZyY9siqiU+9ykIbldBxND1j+PmpqUJ+ylTwiNQN8Yggnwyf/J3Nh+DaiF5g6zhQ
 ko8w==
X-Gm-Message-State: AOAM5314oUmMEOTzjG3pqs0l8GNZkDLcmZuErtwfY9awUxjOLxjFAwzB
 /i4TnUihHovY//eaAcIonhXXKX548OqUjdU76aNRmAJz6/w=
X-Google-Smtp-Source: ABdhPJxL/m/k6XxMkyE7L19JEA201BWY3sE8Um7nqEQFKcLTodYW+Sk7xyXm3GvgQ8OfvFzDIn4Y+G4NyFjRH2LJFBU=
X-Received: by 2002:a05:6a00:1695:b029:142:2501:34e4 with SMTP id
 k21-20020a056a001695b0290142250134e4mr10899386pfc.61.1600352242908; Thu, 17
 Sep 2020 07:17:22 -0700 (PDT)
MIME-Version: 1.0
References: <CANZrA2ZnJZ-ZbAXT6+1TPzEg1QyzjKKWUaKakLkUHKNJkg0NLg@mail.gmail.com>
 <20200901051320.3591001-1-Florian.LaRoche@gmail.com>
 <20200917140403.docm3m7ilkcaanha@tomti.i.net-space.pl>
In-Reply-To: <20200917140403.docm3m7ilkcaanha@tomti.i.net-space.pl>
From: Florian La Roche <florian.laroche@googlemail.com>
Date: Thu, 17 Sep 2020 16:16:46 +0200
Message-ID: <CANZrA2aZzSdXKpa-DK0NZ1qm7_CvapFCBA+W7X1z8T1zTvXAaQ@mail.gmail.com>
Subject: Re: [PATCH] If $hints is not set, we can reduce the output into
 grub.cfg from 5 lines to just 1 line.
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Florian La Roche via Grub-devel <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::42d;
 envelope-from=florian.laroche@googlemail.com; helo=mail-pf1-x42d.google.com
X-detected-operating-system: by eggs.gnu.org: No matching host in p0f cache.
 That's all we know.
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Thu, 17 Sep 2020 14:17:31 -0000

Hello grub-devel people and Daniel Kiper,

Am Do., 17. Sept. 2020 um 16:04 Uhr schrieb Daniel Kiper <dkiper@net-space.pl>:
>
> On Tue, Sep 01, 2020 at 07:13:20AM +0200, Florian La Roche via Grub-devel wrote:
>
> Missing SOB as previously... I can add it on your behalf if you are OK
> with it. Otherwise Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Yes, please add. (Next time I'll make sure to send this in complete form.)

best regards,

Florian La Roche

