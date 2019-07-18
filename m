Received: from list by lists.gnu.org with archive (Exim 4.86_2)
	id 1ho9Sd-0004QH-Jk
	for mharc-grub-devel@gnu.org; Thu, 18 Jul 2019 12:40:51 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:40983)
 by lists.gnu.org with esmtp (Exim 4.86_2)
 (envelope-from <phcoder@gmail.com>) id 1ho9Sb-0004PR-3T
 for grub-devel@gnu.org; Thu, 18 Jul 2019 12:40:50 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <phcoder@gmail.com>) id 1ho9Sa-000403-4y
 for grub-devel@gnu.org; Thu, 18 Jul 2019 12:40:49 -0400
Received: from mail-ed1-x529.google.com ([2a00:1450:4864:20::529]:40672)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1ho9SZ-0003yX-Nb
 for grub-devel@gnu.org; Thu, 18 Jul 2019 12:40:47 -0400
Received: by mail-ed1-x529.google.com with SMTP id k8so30968751eds.7
 for <grub-devel@gnu.org>; Thu, 18 Jul 2019 09:40:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc; bh=xqnn7kk9mBw3Y0XsKXZvX2EQmzpI1fGlLEsIKXDh97s=;
 b=S0Vp0dPEXlw4LtPOdliZ4Mdq2rGNWwENZFAHl9Zey8Fd43SAOJW209I2/1q8qzucVu
 7aVnRtBcLj8xl0XPPar5Rza+SPFUIafahxIyJgKPq8JZ8BlvVwpyw6QNssD7qLJr/4/h
 7hHyfTM9PC6+tI7IG1voTUSbHwK9g8u3yyvKpzRVLFJFhQGDLt6dhxxv5AAMV5GcGB41
 ZM3pd6npOoD+8X2i+kFq9/uhfzVRUOWgluP92roCoLja0hMR8vHuEHkcb8pAoSM+QVDl
 iFs73l9zgsNeygHirX4gWQzuqVYQJa2OnXxnbiyW5zyQxQ+WhVtXdpZdXboS3385MHmx
 R1FQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=xqnn7kk9mBw3Y0XsKXZvX2EQmzpI1fGlLEsIKXDh97s=;
 b=fD2m8oVX4eHwKkhsJrcSFPtlprLmg0pO/Rct8gqOxyElZh+8xFRlDGUiXdjf3ym9fZ
 0GChmgiDlUhQ8rAUGWsvVdZVZwgoV1Mtk9fiCScvS0+tVNSZssC9SW+zws8VwUGJadma
 r33/zj7nR0jX24OgFmb/OvLkMFvgr7yx5E+YlPptltOkn2PDcLG96IFwSpQGoGUgf1Qr
 7mneoONJzvloXDqO2HkSgZopA07ThEgtRZa2ah7CcRAHNdh3UCxbsX3r4BV+LKlxi/h/
 ntHfZdQp9SaWplQqaNgiImQO3c1hN749iykZo0D7aatXs3ocjzXQgjq6hNb5K2JGwhCF
 +5zQ==
X-Gm-Message-State: APjAAAWElVBymxpAHesseVn2af8klV1uSLgt0xw8G++0SZtvczUdoOxq
 MsaMqsUd6XsfZC4aSQgtekoiywdYWc840hZW3n4INNFW
X-Google-Smtp-Source: APXvYqz+/DZgkUjV42WL7ARNMjAxnjXHLQpQMexenYVW91PdjftTYAGWxUv6mCmEvZDIoJmUg3f1aWINYOGvBDMpiXA=
X-Received: by 2002:a50:8825:: with SMTP id b34mr41623223edb.22.1563468045721; 
 Thu, 18 Jul 2019 09:40:45 -0700 (PDT)
MIME-Version: 1.0
References: <trinity-aecb0855-409c-49d1-88b6-e385a7165fa2-1560161561623@3c-app-gmx-bs78>
 <20190618125429.kqp4k3btbainjpnk@tomti.i.net-space.pl>
In-Reply-To: <20190618125429.kqp4k3btbainjpnk@tomti.i.net-space.pl>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 18 Jul 2019 18:40:34 +0200
Message-ID: <CAEaD8JNGHw=yBd5eeLpkZu5f3mYOY=qzOjKKR-LOW5qRCY=R_A@mail.gmail.com>
Subject: Re: APFS support
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Steffen Sobiech <sslayer@gmx.de>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2a00:1450:4864:20::529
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
X-List-Received-Date: Thu, 18 Jul 2019 16:40:50 -0000

Same here. I'm curious as to how it differs from ZFS. It looks a bit
like ZFS rip-off and I know that Apple has experimented with ZFS in
the past

On Tue, Jun 18, 2019 at 2:57 PM Daniel Kiper <dkiper@net-space.pl> wrote:
>
> On Mon, Jun 10, 2019 at 12:12:41PM +0200, Steffen Sobiech wrote:
> > is there anything planned to add support for Apple's APFS file system to grub2?
>
> I have not heard about any such plans. However, if somebody sends patches
> then I will be happy to review them.
>
> Daniel
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel



-- 
Regards
Vladimir 'phcoder' Serbinenko

