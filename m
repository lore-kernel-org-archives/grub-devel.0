Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jLkgi-0006D9-Vj
	for mharc-grub-devel@gnu.org; Tue, 07 Apr 2020 05:38:32 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:35536)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <javierm@redhat.com>) id 1jLkgg-0006Co-1E
 for grub-devel@gnu.org; Tue, 07 Apr 2020 05:38:31 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <javierm@redhat.com>) id 1jLkgc-0008Bh-Ai
 for grub-devel@gnu.org; Tue, 07 Apr 2020 05:38:29 -0400
Received: from us-smtp-delivery-1.mimecast.com ([205.139.110.120]:56186
 helo=us-smtp-1.mimecast.com)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <javierm@redhat.com>) id 1jLkgc-0008Ac-7C
 for grub-devel@gnu.org; Tue, 07 Apr 2020 05:38:26 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1586252305;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=dWILAy7b133kXinUKITf3qrNvCOU6BmwkfPsojXOdSY=;
 b=a0qMP0B2NJA5UHlnfyx5OPzavQaYyfTLxcsaICz5opPZKg1iIQeBEtv3xYzMBfM57+IreQ
 4kqWmUn4yYeAH3mv2eoSfbSwAg5fncbUHkX1ESwWLCtNmR0UdVio3JyzmMGIsRzgQcAytT
 r2pPcwyK6PsCP+Q9umTmk1CY3wzZ/gQ=
Received: from mail-ed1-f70.google.com (mail-ed1-f70.google.com
 [209.85.208.70]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-112-_QbM_pBMN9-QiV1tXMuI-Q-1; Tue, 07 Apr 2020 05:38:21 -0400
X-MC-Unique: _QbM_pBMN9-QiV1tXMuI-Q-1
Received: by mail-ed1-f70.google.com with SMTP id j10so2526744edy.21
 for <grub-devel@gnu.org>; Tue, 07 Apr 2020 02:38:21 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:subject:to:cc:references:from:message-id:date
 :user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=dWILAy7b133kXinUKITf3qrNvCOU6BmwkfPsojXOdSY=;
 b=EwkXEqOR06qQFMV3OBDB3iw95fsbyKnUVgp9n3VeUCzL4ZblDa5wvR1nZlFONiyGeM
 m4D6f+gmoSZDARSXBTj62HNkXPScZB2QqnkwWvit691kiVATO9V1S5E7i4wtPz9w8DCD
 IPgQcEiSiPiYi6o2wMLQDAvJXaIe61utP60mAYg892O+hlgor6UUHi6pvWmW2cTKs4Wl
 CrZujLfjDhAkTobjKeFNR8T7DfdQrIIg/JLAnxk2qMwFXqFOFFDMVd0qEQCyE8VEAnnu
 ApXF6oOSJchnsySVbbVso0dKMnwQ5OS4HU/KGB4az+Qi/m4B10NYViaPe+ylCVeI6s4Y
 PUYQ==
X-Gm-Message-State: AGi0PuY2nqQDzu9NUqa6cPPqR6AKm6/M9b2IJLu0S+H55KlHDPdf0Z9H
 ETudfHLToTwIP8w8i9yfPhtEUusbFhVENhfU+GhVbhms8vTsN4nPYD6xVRxfMPkUG8JIuf+ejus
 3/NdoU837+OE=
X-Received: by 2002:a17:906:cec4:: with SMTP id
 si4mr1193975ejb.192.1586252300089; 
 Tue, 07 Apr 2020 02:38:20 -0700 (PDT)
X-Google-Smtp-Source: APiQypJ409QkRzLldMA4KFN6qM4JNjZU9OdblNNF9Gg8BtbsXDQuB+8HlNEdTNDouE99KOYXsBiSpQ==
X-Received: by 2002:a17:906:cec4:: with SMTP id
 si4mr1193954ejb.192.1586252299842; 
 Tue, 07 Apr 2020 02:38:19 -0700 (PDT)
Received: from ?IPv6:2a01:c50f:ab80:6700:527f:85b3:5615:ff0b?
 ([2a01:c50f:ab80:6700:527f:85b3:5615:ff0b])
 by smtp.gmail.com with ESMTPSA id x10sm3134382ejn.90.2020.04.07.02.38.18
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 07 Apr 2020 02:38:19 -0700 (PDT)
Subject: Re: [PATCH v2 2/4] configure: Enforce gnu99 C language standard
To: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org
Cc: eschwartz@archlinux.org, floppym@gentoo.org, leif@nuviainc.com,
 olaf@aepfle.de, phcoder@gmail.com, pjones@redhat.com
References: <20200403124503.12779-1-daniel.kiper@oracle.com>
 <20200403124503.12779-3-daniel.kiper@oracle.com>
From: Javier Martinez Canillas <javierm@redhat.com>
Message-ID: <0d9659d3-dc03-9f50-8bd6-c62afe0848b2@redhat.com>
Date: Tue, 7 Apr 2020 11:38:16 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.6.0
MIME-Version: 1.0
In-Reply-To: <20200403124503.12779-3-daniel.kiper@oracle.com>
Content-Language: en-US
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=windows-1252
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 205.139.110.120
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
X-List-Received-Date: Tue, 07 Apr 2020 09:38:31 -0000

On 4/3/20 2:45 PM, Daniel Kiper wrote:
> Commit d5a32255d (misc: Make grub_strtol() "end" pointers have safer
> const qualifiers) introduced "restrict" keyword into some functions
> definitions. This keyword was introduced in C99 standard. However, some
> compilers by default may use C89 or something different. This behavior
> leads to the breakage during builds when c89 or gnu89 is in force. So,
> let's enforce gnu99 C language standard for all compilers. This way
> a bit random build issue will be fixed and the GRUB source will be
> build consistently regardless of type and version of the compiler.
> 
> It was decided to use gnu99 C language standard because it fixes the
> issue mentioned above and also provides some useful extensions which are
> used here and there in the GRUB source. Potentially we can use gnu11 too.
> However, this may reduce pool of older compilers which can be used to
> build the GRUB. So, let's live with gnu99 until we do not discover that
> we strongly require a feature from newer C standard.
> 
> Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
> ---
> v2 - suggestions/fixes:
>    - unconditionally enforce gnu99 C language standard
>      (suggested by Leif Lindholm).
> ---
>  configure.ac | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/configure.ac b/configure.ac
> index b2576b013..fc74ee800 100644
> --- a/configure.ac
> +++ b/configure.ac
> @@ -80,6 +80,10 @@ if test "x$TARGET_CFLAGS" = x; then
>    TARGET_CFLAGS=-Os
>  fi
> 

I would add a comment here explaining why gnu99 is enforced.
 
> +BUILD_CFLAGS="-std=gnu99 $BUILD_CFLAGS"
> +HOST_CFLAGS="-std=gnu99 $HOST_CFLAGS"
> +TARGET_CFLAGS="-std=gnu99 $TARGET_CFLAGS"
> +

Do you want to allow distros to override the -std option or do you want to
always force to use gnu99? If the latter then I think instead it should be:

BUILD_CFLAGS="$BUILD_CFLAGS -std=gnu99"
HOST_CFLAGS="$HOST_CFLAGS -std=gnu99"
TARGET_CFLAGS="$TARGET_CFLAGS -std=gnu99"

Best regards,
-- 
Javier Martinez Canillas
Software Engineer - Desktop Hardware Enablement
Red Hat


