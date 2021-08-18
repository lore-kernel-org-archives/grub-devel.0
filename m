Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mGPmI-0006t1-P1
	for mharc-grub-devel@gnu.org; Wed, 18 Aug 2021 13:55:02 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:40728)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dimitri.ledkov@canonical.com>)
 id 1mGPmG-0006sj-TL
 for grub-devel@gnu.org; Wed, 18 Aug 2021 13:55:01 -0400
Received: from smtp-relay-canonical-0.canonical.com ([185.125.188.120]:40832)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dimitri.ledkov@canonical.com>)
 id 1mGPmF-0007rD-2O
 for grub-devel@gnu.org; Wed, 18 Aug 2021 13:55:00 -0400
Received: from mail-io1-f72.google.com (mail-io1-f72.google.com
 [209.85.166.72])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-canonical-0.canonical.com (Postfix) with ESMTPS id F084F4059B
 for <grub-devel@gnu.org>; Wed, 18 Aug 2021 17:54:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1629309294;
 bh=8/uwHzpkvC4DnMfpwS9sO8mgFOaKMImuhGYhjayHjMk=;
 h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
 To:Cc:Content-Type;
 b=PToRrsE0Q7MwabaErsuUp689YdULbFiFuLA6WOHEYqZcXoZ3ESAVKRR3iL9qtJezw
 R4BGrO74ISbGZJs/7EqSUtRFWP8ZqeZTHJJeMjUehWdbvQ/HL7dB/hHj9n0BCAtN6z
 1nRf0QcAayYKNnLx30FwfMiDDK+2Y7XitGA6HUa2JM0GyO+9Z2LfX6C0v1xFed0lXX
 7A6dMAzELafq9u6iy9OVc6ZhHmI1DtXd6wHCyp58sJgJtwlsZMoU8rbIC2nz/j9EZP
 +CPc7gsT8UJf1AFhrs6LxcvrQ+KhpyrMxPZ3vnjpfzs5b2QikAFBJjhlng38vxNbR/
 aKdyyxkmjghdw==
Received: by mail-io1-f72.google.com with SMTP id
 b202-20020a6bb2d3000000b005b7fb465c4aso1640562iof.17
 for <grub-devel@gnu.org>; Wed, 18 Aug 2021 10:54:54 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=8/uwHzpkvC4DnMfpwS9sO8mgFOaKMImuhGYhjayHjMk=;
 b=hUzWazDnuN8x/Ba6mbMrUIkhC3amRaq7UIHlN6omdlaCha3V/jh8g5kSVrw0ekNMdG
 5nleSWOqJUKiGnw4ISunBBgrbkcAB72Pq9M/9QDugi44EjNC562A3uLDi/i8yyzA1ojO
 u+c3vDhd/xAoLguVewT86efjNC/MJhhwxia8cMkR5vQhIclxaf6a4mh+TkbumW6u76hM
 jYvX7CCvIAq1y/gsTn0zMYq/S+XxKDFCWtCUwuTQWTYdGQsXsa6g/G1a8pKoMroR15gO
 iEFAjp84iHkKJSCcDcRIhfKANP0glQIiVzoN2LFUJ9peccXz/2SykO/iatFnWNFSrGS/
 /Vag==
X-Gm-Message-State: AOAM532FbRzWwZ9ZprgVnnltkkSIQnCpkK9W59E1MUP7kZhVlP5gXBfb
 PEqs/4i9iRGFkWY2ts8bPoBLlPCg5z5c0iVA5k3CMqdEUdUGGEU5df99GkUMyP87+k5lTEsn7ZV
 D/a44PpRag0acgnyUIbdf/HrHLTb8ehaj+xakDr7jVIKT
X-Received: by 2002:a92:ce03:: with SMTP id b3mr6862435ilo.267.1629309293833; 
 Wed, 18 Aug 2021 10:54:53 -0700 (PDT)
X-Google-Smtp-Source: ABdhPJxprrPdfZx8MJKP5woOydVKb9CyIpAhesvbRRXogBZdIRvGvO7Gap0FWl3+3QSpWJ+EyytNah+ZdBG6QTJfyzg=
X-Received: by 2002:a92:ce03:: with SMTP id b3mr6862427ilo.267.1629309293641; 
 Wed, 18 Aug 2021 10:54:53 -0700 (PDT)
MIME-Version: 1.0
References: <20210806064508.4489-1-pvorel@suse.cz>
 <20210806064508.4489-2-pvorel@suse.cz>
 <CADWks+b5X9Y64MN6k57K5Bq0NOtRAq3PYk7G-xXMao1e6PkaZQ@mail.gmail.com>
 <YR1IhG1OhleMVS7C@pevik>
In-Reply-To: <YR1IhG1OhleMVS7C@pevik>
From: Dimitri John Ledkov <dimitri.ledkov@canonical.com>
Date: Wed, 18 Aug 2021 18:54:18 +0100
Message-ID: <CADWks+YUc7U_UNW4_XwOTc9grT2Q2juOJqnGYa6W5GqCirGJTw@mail.gmail.com>
Subject: Re: [PATCH 2/2] autogen.sh: Detect python
To: Petr Vorel <pvorel@suse.cz>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <daniel.kiper@oracle.com>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=185.125.188.120;
 envelope-from=dimitri.ledkov@canonical.com;
 helo=smtp-relay-canonical-0.canonical.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Wed, 18 Aug 2021 17:55:01 -0000

On Wed, Aug 18, 2021 at 6:51 PM Petr Vorel <pvorel@suse.cz> wrote:
>
> Hi,
>
> > Personally I would just change it to "set PYTHON to python3 if not set" and
> > that's it.
> Why bothering user to set environment variable when autodetection is possible?
>
> > Python2 is irrelevant.
> Fair enough for me to drop python 2 from autodetection. There probably aren't
> many people who would like to use new grub in old distros. But again, when the
> support is there, why to drop it?

10 year old distributions have python3.



--
Regards,

Dimitri.

