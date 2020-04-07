Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jLkn7-0008RV-4t
	for mharc-grub-devel@gnu.org; Tue, 07 Apr 2020 05:45:09 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:36289)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <javierm@redhat.com>) id 1jLkn5-0008RK-1M
 for grub-devel@gnu.org; Tue, 07 Apr 2020 05:45:07 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <javierm@redhat.com>) id 1jLkn4-0007AE-5c
 for grub-devel@gnu.org; Tue, 07 Apr 2020 05:45:06 -0400
Received: from us-smtp-1.mimecast.com ([205.139.110.61]:24162
 helo=us-smtp-delivery-1.mimecast.com)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <javierm@redhat.com>) id 1jLkn4-00079j-2D
 for grub-devel@gnu.org; Tue, 07 Apr 2020 05:45:06 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1586252705;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=5t296VlOty57bL44joe5koqufqoFf0AvQH9OuU7A11w=;
 b=BL/ubLZEL9GedMI1iBm2dQRaH8iOL13oy+wTgHCb2uBAX+T78XGz+XayI9WPcGx5im3GJo
 AkW6PQtCXJo15vvj3QJrPaublB8pBGDxUExB0bajBAwAJcIjHq3HoBU7AHE3T+ZjTCCf7N
 a6DMbrZZseZC3zOTLHj/cwfTuJy4oTE=
Received: from mail-ed1-f69.google.com (mail-ed1-f69.google.com
 [209.85.208.69]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-230-lX9oTtQbNmaqK1KXKj3w7w-1; Tue, 07 Apr 2020 05:45:02 -0400
X-MC-Unique: lX9oTtQbNmaqK1KXKj3w7w-1
Received: by mail-ed1-f69.google.com with SMTP id q29so2639755edc.1
 for <grub-devel@gnu.org>; Tue, 07 Apr 2020 02:45:01 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:subject:to:cc:references:from:message-id:date
 :user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=5t296VlOty57bL44joe5koqufqoFf0AvQH9OuU7A11w=;
 b=I5BvUY4T+FrX06vLcps2a0Apd7jmzgeo050Z07cYC+zP0P5YDcTaVWhWEq9yH/RuV6
 /lOCmDzMisoCbbvyfTykwXpRtK1I1EMSpPw1OQ8zoGnhPGHJKHAC8lV5wzjXo0xvoH2+
 ZoQ6iigke6BuiXOaaPtQ66BcPov0VxogXDb5pXCC3d1EkTHyULUeo1z0+1LvoIEHryfW
 05X8W7zPeJcySvLL8b2m407oPjz4RDiDL7Uy0A0lkgb3tCqCt6yluxktl+iqwWDwXex/
 s5ODRlMTx3YpzFTYmXacRe+/xVt++fhujwwWXJR462pcESWGlfrNcR7i0p0wYD1lSmeB
 yQJQ==
X-Gm-Message-State: AGi0PubKxXtyTMevHqAAx+AMEPQxyLhk2bkGt1xMzlpT2r3wMdC3BSjq
 afABpYClshZTckz1nHF9Hw89N2MXaZsFvEnjPvAVCmQIEOhO4LKPpGP3wiTSw0xAv7ITUrax9pC
 +ubPqfjdoId4=
X-Received: by 2002:aa7:dccd:: with SMTP id w13mr1194679edu.94.1586252701038; 
 Tue, 07 Apr 2020 02:45:01 -0700 (PDT)
X-Google-Smtp-Source: APiQypJiC3l3u7pk3nQVGZ0OJI1mp5ft/Dy2fDaoBaA6CqX4a3O8LOD5RBXcIM52m0KSnbMURiZZzw==
X-Received: by 2002:aa7:dccd:: with SMTP id w13mr1194663edu.94.1586252700860; 
 Tue, 07 Apr 2020 02:45:00 -0700 (PDT)
Received: from ?IPv6:2a01:c50f:ab80:6700:527f:85b3:5615:ff0b?
 ([2a01:c50f:ab80:6700:527f:85b3:5615:ff0b])
 by smtp.gmail.com with ESMTPSA id v15sm1992823eds.95.2020.04.07.02.44.58
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 07 Apr 2020 02:45:00 -0700 (PDT)
Subject: Re: [PATCH v2 4/4] autogen: Replace -iname with -ipath in find command
To: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org
Cc: eschwartz@archlinux.org, floppym@gentoo.org, leif@nuviainc.com,
 olaf@aepfle.de, phcoder@gmail.com, pjones@redhat.com
References: <20200403124503.12779-1-daniel.kiper@oracle.com>
 <20200403124503.12779-5-daniel.kiper@oracle.com>
From: Javier Martinez Canillas <javierm@redhat.com>
Message-ID: <010e2876-2b1b-e3a4-3e6c-bd0dc4fb1839@redhat.com>
Date: Tue, 7 Apr 2020 11:44:56 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.6.0
MIME-Version: 1.0
In-Reply-To: <20200403124503.12779-5-daniel.kiper@oracle.com>
Content-Language: en-US
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=windows-1252
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 205.139.110.61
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
X-List-Received-Date: Tue, 07 Apr 2020 09:45:08 -0000

On 4/3/20 2:45 PM, Daniel Kiper wrote:
> ..because -iname cannot be used to match paths.
> 
> Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
> ---

Reviewed-by: Javier Martinez Canillas <javierm@redhat.com>

Best regards,
-- 
Javier Martinez Canillas
Software Engineer - Desktop Hardware Enablement
Red Hat


