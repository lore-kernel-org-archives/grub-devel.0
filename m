Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nHDut-000660-66
	for mharc-grub-devel@gnu.org; Mon, 07 Feb 2022 18:59:32 -0500
Received: from eggs.gnu.org ([209.51.188.92]:55404)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chris@colorremedies.com>)
 id 1nHDuj-00064Z-Tc
 for grub-devel@gnu.org; Mon, 07 Feb 2022 18:59:24 -0500
Received: from [2607:f8b0:4864:20::b31] (port=43624
 helo=mail-yb1-xb31.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <chris@colorremedies.com>)
 id 1nHDuf-0002Gv-9B
 for grub-devel@gnu.org; Mon, 07 Feb 2022 18:59:19 -0500
Received: by mail-yb1-xb31.google.com with SMTP id 192so18757155ybd.10
 for <grub-devel@gnu.org>; Mon, 07 Feb 2022 15:58:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=colorremedies-com.20210112.gappssmtp.com; s=20210112;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :content-transfer-encoding;
 bh=+uXN3OlciiGjdxuY6MiLZ88AyIrOdYxhETjfrmt1MhE=;
 b=59mHYWMY7so/X3OKNG/9dub2I1RA+Gs309OqN1ZM3gGYm4VABrTwgWNxwJ1JEFbJTb
 hYmVR6bEhxTVuTznVdCI7e/7CHWDbDaSBQRjokYty4KV8ocdueT60lwiGDuy2gYCEKzd
 NsfiHJAADSxi5gBN19uajpPKBMTYkDrNlQV48Mgnv2LjiWenaFtKC4MslDQKZ5owx0WH
 0Wk7CgIaXb9NuVvZfFYFNCDQqt2xS8iQwu3HxiyUq2cK5RuKjsl8WQBxnq8yLSSQyAxs
 Dk2ch1zDUeLMqFypEhKnjQ7GSlislgJtThWQ+yRwtKG/k3tiO0dYgQQU+MWqzFgbNAVu
 nWuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:content-transfer-encoding;
 bh=+uXN3OlciiGjdxuY6MiLZ88AyIrOdYxhETjfrmt1MhE=;
 b=8OMAcNwuiGsZ6BD7FtyZaKdNzN7mkit1xCFWMRfzOe1uIwg9JOwhuOvB9ROywrjzeC
 Cph14dobyoaYIQp9clLuayEdfCR8XrGBU+eMyEj7upGoP33weJdpmDidn07A40+jan+S
 3U/Kp+VopbZ6Xiuj99zM+FQFD5UDhXxtoneEUlEaqbgueRxChunM+IebUSPRGIrECAEH
 TZA6DJ7r8mZlGrSEoKF5xhxl3bP84u9S400uvHYgpd1uXVqFXBSttvc3FPaC2JRwvyZ7
 3vp8sabfeToJ+8Jy+DWrWPjthIsoKRfX28BzWdq24e1zIICEBsCnjx5ncfkYNVCIfcV0
 f3oA==
X-Gm-Message-State: AOAM532wVyM21lPol3qqkVHaWLHa5bbUBn+5ZWLZcj/dis98nlhZZtCw
 KaJNYNQA1RPIN1ENR2vYmgbol8oao1tjilLmpDnGxxW8Ufi18PXt
X-Google-Smtp-Source: ABdhPJyyIWlZzQyODMfYTU0081fZGSEVu+pmU1Ot6OKtJiSHnvQPQdtqAP7BQfYu7qmgVyecEb0wazGSZxmskboWq1k=
X-Received: by 2002:a25:4188:: with SMTP id o130mr2241819yba.400.1644278337968; 
 Mon, 07 Feb 2022 15:58:57 -0800 (PST)
MIME-Version: 1.0
References: <CAJCQCtR+4STKn8kBJF5ur7KJ-xZch2vtggPNsLw0wXz10MKbJQ@mail.gmail.com>
 <-SyCad71bO6B_qsp9x9zu4Jp8Q53xZfbSYEVMy_7f7Z4Zj4iMujDXJruyNnr0MTi7yVfwnTG8E3YFzfP3xT8S5JPPyvXz9zi1_UG7OkYWTM=@fomin.one>
In-Reply-To: <-SyCad71bO6B_qsp9x9zu4Jp8Q53xZfbSYEVMy_7f7Z4Zj4iMujDXJruyNnr0MTi7yVfwnTG8E3YFzfP3xT8S5JPPyvXz9zi1_UG7OkYWTM=@fomin.one>
From: Chris Murphy <lists@colorremedies.com>
Date: Mon, 7 Feb 2022 16:58:42 -0700
Message-ID: <CAJCQCtRgFNGCBLVfHmHJtP5iOP6ZEmFpp0s+CiiU8KHmeJfVkw@mail.gmail.com>
Subject: Re: search by partition type guid supported?
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::b31
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::b31;
 envelope-from=chris@colorremedies.com; helo=mail-yb1-xb31.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, PDS_HP_HELO_NORDNS=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 RDNS_NONE=0.793, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Mon, 07 Feb 2022 23:59:25 -0000

On Sat, Jan 29, 2022 at 6:25 AM Maxim Fomin <maxim@fomin.one> wrote:
>
> Hi,
>
> It seems that grub 'search' command does not work with gpt partition type=
 codes. However search for partition *type* uuid (unlike unique partition u=
uid) can result in two or more devices in multiboot environment - this leav=
es the question how to choose among them. Except this, I think adding suppo=
rt for 'search' command is easy, but grub developers may not agree that thi=
s feature is usefull.

Discoverable Partitions Spec uses language like this, to deal with
such ambiguity:

>On systems with matching architecture, the first partition with this type =
UUID on the disk containing the active EFI ESP is automatically mounted to =
the root directory /.

I think this can be dealt with by specification or distribution use
case requirements. In any case it can be made unambiguous, I'm not
super fussy how that's done. The advantage of this is permitting
static creation of configuration files, less dependency on customized
configuration.



--=20
Chris Murphy

