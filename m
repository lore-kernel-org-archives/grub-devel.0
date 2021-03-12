Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lKjz4-00040X-2G
	for mharc-grub-devel@gnu.org; Fri, 12 Mar 2021 10:45:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:49014)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <guilherme.piccoli@canonical.com>)
 id 1lKjz1-0003oR-5r
 for grub-devel@gnu.org; Fri, 12 Mar 2021 10:45:47 -0500
Received: from youngberry.canonical.com ([91.189.89.112]:58970)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_CBC_SHA1:128)
 (Exim 4.90_1) (envelope-from <guilherme.piccoli@canonical.com>)
 id 1lKjyz-0001WU-IN
 for grub-devel@gnu.org; Fri, 12 Mar 2021 10:45:46 -0500
Received: from mail-ed1-f71.google.com ([209.85.208.71])
 by youngberry.canonical.com with esmtps
 (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128) (Exim 4.86_2)
 (envelope-from <guilherme.piccoli@canonical.com>) id 1lKjyw-00027e-CG
 for grub-devel@gnu.org; Fri, 12 Mar 2021 15:45:43 +0000
Received: by mail-ed1-f71.google.com with SMTP id q2so11679699edt.16
 for <grub-devel@gnu.org>; Fri, 12 Mar 2021 07:45:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=ZAmYAcv3DCQAwrr1xOa+4RaL+tgofa1zOMiWa0uiPkg=;
 b=jsGiAbKVAq73Km7CRtqpxmna7k6uuHLyWk7873aPj8zrIeJwo9gL9cURxfimjCmm/y
 HSDN2sDhpOh9KoFUlpDIqK6CQI9sNetjIcK/KlbYZr81sgypaIjF1iLNokFP5enb+Ji3
 vw3h7vIKjdDg2FW1pZ6gWKK/w9R2/y8h+OI9gB3E4inuAc7G16SaFZceMbDNW+aUZTC8
 dro7uQTF5I+F+9Ykzh5QeYaoutE9Nv6W12VF6bEuSUab9FpmlpJmhLjqpfbN0PEpcwpm
 VQgCOt0kp041aSZSXigSVldO4TtGvzw3VF5nrTreTNQoE3M0vAmAmQfvNgHQaxx4FLpL
 W9wQ==
X-Gm-Message-State: AOAM533U5r1eCZVEnwERVfWTO8+4m55Zp4ReTUU65g5KJ5OVlYdz69U9
 BVt/r95unAi7CZlH13cJcHU0R3BqnyCKG7RaxtUSOnu515SljzPuogydO0EnJvL6Rvue4fcHPIK
 VNxDp9U3WwRSY/NWU8sxMOhZJTn6XM0o9Al3O/ejm505M
X-Received: by 2002:aa7:c654:: with SMTP id z20mr3938785edr.377.1615563942183; 
 Fri, 12 Mar 2021 07:45:42 -0800 (PST)
X-Google-Smtp-Source: ABdhPJzYpC7yRAuk+w49X+SD3pQeIsy8ExFqU80hB2WzYRt1iNhBbbYgxoAl6zRVKEwY+l8Nhyj/jp/KH1pgGTH1QGA=
X-Received: by 2002:aa7:c654:: with SMTP id z20mr3938770edr.377.1615563942000; 
 Fri, 12 Mar 2021 07:45:42 -0800 (PST)
MIME-Version: 1.0
References: <32eb0b0f-ebc8-4948-20b9-b357eda048fb@canonical.com>
In-Reply-To: <32eb0b0f-ebc8-4948-20b9-b357eda048fb@canonical.com>
From: Guilherme Piccoli <gpiccoli@canonical.com>
Date: Fri, 12 Mar 2021 12:45:06 -0300
Message-ID: <CAHD1Q_wKNFKZTr2QNF5ddtK=N_Nt6ANw6iT0O=rrzZa-4h8kkg@mail.gmail.com>
Subject: Re: i386/biosdisk - int 13h/service 48h response buffer issue?
To: bug-grub@gnu.org, grub-devel@gnu.org
Cc: "Guilherme G. Piccoli" <kernel@gpiccoli.net>, 
 "Heitor R. Alves de Siqueira" <halves@canonical.com>,
 Jay Vosburgh <jay.vosburgh@canonical.com>, 
 Dan Streetman <ddstreet@canonical.com>, Gavin Guo <gavin.guo@canonical.com>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: none client-ip=91.189.89.112;
 envelope-from=guilherme.piccoli@canonical.com; helo=youngberry.canonical.com
X-Spam_score_int: -68
X-Spam_score: -6.9
X-Spam_bar: ------
X-Spam_report: (-6.9 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_HI=-5,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
 SPF_NONE=0.001 autolearn=unavailable autolearn_force=no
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
X-List-Received-Date: Fri, 12 Mar 2021 15:45:47 -0000

Hi GRUB community, do we have any news about this one?
Appreciate any advice.

Cheers,


Guilherme

