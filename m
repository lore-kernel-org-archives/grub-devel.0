Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1puAyc-0006gt-Dt
	for mharc-grub-devel@gnu.org; Wed, 03 May 2023 07:48:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1puAyb-0006f4-KF
 for grub-devel@gnu.org; Wed, 03 May 2023 07:48:53 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1puAyZ-0006nP-VN
 for grub-devel@gnu.org; Wed, 03 May 2023 07:48:53 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1683114530;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=Cxgla97QP5Uco89yeV4B5lJipQbQ1LmwZ5DARHpj93A=;
 b=dHbwspKF+NyXQRlATQmNa5EJBIPQHve09h3WFsruklmQRP42b3KsZN5iS1cI3l3kqb2U5T
 zovg7sEpZKUdDE05ndtGAlbM5sQhoQrtZ+vv81QxbRkDXVTWNfPZUn+SpdqUq1gBMHJJtR
 9GxGhgQ+cNDkOCI9GnlGXcvP7IuTvYQ=
Received: from mail-lf1-f70.google.com (mail-lf1-f70.google.com
 [209.85.167.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-142-N6twAFu0N3C_1GJpEGYGBg-1; Wed, 03 May 2023 07:48:49 -0400
X-MC-Unique: N6twAFu0N3C_1GJpEGYGBg-1
Received: by mail-lf1-f70.google.com with SMTP id
 2adb3069b0e04-4edb90ccaadso2901858e87.3
 for <grub-devel@gnu.org>; Wed, 03 May 2023 04:48:48 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1683114527; x=1685706527;
 h=to:subject:message-id:date:user-agent:from:references:in-reply-to
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=Cxgla97QP5Uco89yeV4B5lJipQbQ1LmwZ5DARHpj93A=;
 b=IIPMav767J0b6H4UmRJaqF7tKYYlGSquGBM71bb9oGDCzVpe5eNw/5zXpSw4WgE8ok
 gfb98bMSqoPXXO59UwFyon6WGx+BUQqVmXrpcHKhNxJ18qyTkmz6LOUCQex4lX5uB4u8
 zhK7nviqyuI+EFHdg975hOrYdJWc5nbl6fBIglx+gxafQY2FDR+Xjq4lrY4kLGkwXy9t
 2JHehpFs325K3jCgtR01Bv8d5qOkH2CBRxSPmpRnOgjgY4ZvR2E/a8bWd6B5TYabdlAa
 AbjUvOkt9maptGfTfatllKFffFk99zsbNQE2FsOZCulPuToblGKfyS+odfqGp7d05vuL
 vawg==
X-Gm-Message-State: AC+VfDyMGYpgb52S+E14aNAMuFSfD18S9LyoZk4SqLT4Sq729PAq9Qtp
 2yHfcQOLjywAAmwHrQuD3IeYIBS/tQ47da7qKY1nPnTfO9qkvi2vp/1UWlW+b6D9aDYdcdXgabv
 Vs0MxryW5HgMBS2jRyQJcTMm8OuOUflHZuo8=
X-Received: by 2002:ac2:410a:0:b0:4eb:18d:91de with SMTP id
 b10-20020ac2410a000000b004eb018d91demr868105lfi.43.1683114527411; 
 Wed, 03 May 2023 04:48:47 -0700 (PDT)
X-Google-Smtp-Source: ACHHUZ4xfRHyq1UFgr/ftAmNYYreaLSAAKt13rDQUDFFOYpxL/pAjO0hEKrvz7uhIcSoB+oGsu5EnxzBJNSwhuyliwY=
X-Received: by 2002:ac2:410a:0:b0:4eb:18d:91de with SMTP id
 b10-20020ac2410a000000b004eb018d91demr868098lfi.43.1683114527026; Wed, 03 May
 2023 04:48:47 -0700 (PDT)
Received: from 567203818698 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 3 May 2023 04:48:46 -0700
MIME-Version: 1.0
In-Reply-To: <3f49b1f86fd89f25d7dcb26ac834c9c8@pricom.com.au>
References: <3f49b1f86fd89f25d7dcb26ac834c9c8@pricom.com.au>
From: Oliver Steffen <osteffen@redhat.com>
User-Agent: alot/0.8.1
Date: Wed, 3 May 2023 04:48:46 -0700
Message-ID: <CA+bRGFr0rZxk7ZMc46n-Hmx-mov0tiTr=QjUv+7G-pTaZRn+7Q@mail.gmail.com>
Subject: Re: Installed Fedora 38 (sway) / grub2 on a new HD - boots OK but
 does not have a menuentry item in grub.cfg ?
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=170.10.133.124; envelope-from=osteffen@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -22
X-Spam_score: -2.3
X-Spam_bar: --
X-Spam_report: (-2.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.161,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Wed, 03 May 2023 11:48:53 -0000

Hi Phil,

Quoting Philip Rhoades via Grub-devel (2023-04-22 07:37:45)
> People,
>
> My Fedora WS has 4 drive bays and I access old boot and other HDs in
> bays 2-4.  I just did a clean install of Fedora Sway to /dev/sda -
> everything is fine and the system boots OK but I am confused:
>
> - cat /etc/os-release
>
> NAME="Fedora Linux"
> VERSION="38 (Sway)"
> .
> PRETTY_NAME="Fedora Linux 38 (Sway)"
> ANSI_COLOR="0;38;2;60;110;180"
> .
> VARIANT="Sway"
> VARIANT_ID=sway
>
> - The install picked up old Fedora boot setups which show up in
> /boot/grub2/grub.conf like this:
>
> menuentry 'Fedora Linux 37 (KDE Plasma) (on /dev/sde3)' --class
> gnu-linux --class gnu --class os $menuentry_id_option
> 'osprober-gnulinux-/boot/vmlinuz-6.0.7-301.fc37.x86_64--f6f43412-e6ed-4dff-808b-fe013691c3b6'
> {
>
> - but why is there is not a line like this in /boot/grub2/grub.conf for
> Fedora 38 Sway?
>
> I can see that the appropriate other Sway files are in the /boot tree so
> I am guessing that grub2 somehow knows the proper, default boot image -
> even though the default does not have a menuentry in grub.cfg?
>
> A pointer to a link for info would be great . .

Recent Fedora installs use drop-in files unter /boot/loader/entries
instread of adding menu entries to grub.cfg directly.

For example on my Fedora I see this:

# ls /boot/loader/entries
74d1214a68a2411c9641304cc418fd37-0-rescue.conf
74d1214a68a2411c9641304cc418fd37-6.2.10-300.fc38.x86_64.conf
74d1214a68a2411c9641304cc418fd37-6.2.13-300.fc38.x86_64.conf
74d1214a68a2411c9641304cc418fd37-6.2.8-300.fc38.x86_64.conf

- Oliver
>
>
> Thanks!
>
> Phil.
> --
> Philip Rhoades
>
> PO Box 896
> Cowra  NSW  2794
> Australia
> E-mail:  phil@pricom.com.au
>


