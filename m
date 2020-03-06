Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jAK7I-0000HV-JA
	for mharc-grub-devel@gnu.org; Fri, 06 Mar 2020 16:02:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:42592)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <phcoder@gmail.com>) id 1jAK7G-0000HL-6i
 for grub-devel@gnu.org; Fri, 06 Mar 2020 16:02:43 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <phcoder@gmail.com>) id 1jAK7F-0002uw-38
 for grub-devel@gnu.org; Fri, 06 Mar 2020 16:02:42 -0500
Received: from mail-ed1-x544.google.com ([2a00:1450:4864:20::544]:46589)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1jAK7E-0002sJ-Q1
 for grub-devel@gnu.org; Fri, 06 Mar 2020 16:02:41 -0500
Received: by mail-ed1-x544.google.com with SMTP id y3so4042693edj.13
 for <grub-devel@gnu.org>; Fri, 06 Mar 2020 13:02:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=UCHtTVC8Rqb/ibcuma4WT0KQLqVX2urooE4E9u/tUac=;
 b=oIxkvXc9SlA2hJmzPsECib+uehL3P/gj3qECGIj1KVYgV5M03iRKQjbaCGglilhMGD
 DNHjD2X4KKSWHwHRwhxJt0+jYfTB81PNqSbzwjrmDoKg4LXUZ43fhnEJDwUg4QboBr/v
 OBlwA8Ho/QV9zTMEpcwcOfET2e6KEUvgnn7NPeW6tTZMjrhU344+Nq9vQtl8T5MjWkk+
 UZBGcnhQi+rnzqsQ+/gXzyt6eCqB8noBGMxwd64dUn0DyehBnsL0ZzSa5U87Xv2b+F53
 GbyayScvlKfSBwx3xkorASkE/OItEL9nT9wZ8SQudD59DISxboxwuRs0/WLvzqnD+sYe
 S9xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=UCHtTVC8Rqb/ibcuma4WT0KQLqVX2urooE4E9u/tUac=;
 b=QszuQ169uRKuWdaAMSKnBAJmX7B+Rtn5sjVajdhzXGXKqgqUTL4d008q6Ib1IGZzJq
 pRd1FEc6F9u0iIFLjruuG6ef3BiBtWVQe7DPr+jPrOGyJlwtLHJR2u7OYCng2u/ho3J7
 Gk9qui2Mq4EBWXAfatLjzBIWXKdsLsWL57vb+j7WGJrerxyQS/3NAITSJ7gLRs0IfNrY
 03AW1KDlMWRuMuiyD8/qIPqAwE+pA4dfLQGxU0oYTWgkbkJ9ctvSmBSSu5jxxJGdm3G3
 pBgQU346AttUw1Vo4qgsX3S1KctvZhGHo7IOs8NztP/2f4WyTLv8+i+qc1k/XyUepqqV
 fZKA==
X-Gm-Message-State: ANhLgQ0KIFZ+Hm4prlxI2YkY/dQxz6KU3Z9Q5kxMfgDGUqMkEwiiQ+yi
 FxZHYDj7/bWccjZJw+IVfMY764XZ6xrUSdFT83AGtj5A
X-Google-Smtp-Source: ADFU+vu3NY4pntTkmvvgJShgX4iyjHFBWLzF3rRvK1PDGJphDVlj6nPPIAHeJ426j5mSMau1SdEoLe7OOcCQpzP3qb8=
X-Received: by 2002:a50:ff09:: with SMTP id a9mr5201332edu.157.1583528558968; 
 Fri, 06 Mar 2020 13:02:38 -0800 (PST)
MIME-Version: 1.0
References: <20200304115851.3474263-1-javierm@redhat.com>
 <20200304115851.3474263-9-javierm@redhat.com>
 <CAEaD8JMuMU1KU_jpsmB=OX46ZPEa+owXxmDDL+bfdwGQ_m4nZg@mail.gmail.com>
 <20200306114206.gb7e5d5v5mwejviz@tomti.i.net-space.pl>
 <CAEaD8JOV4heW-NU1L=PTm3ycad6nwUX8PLmEjWoYgYBTm4d1QA@mail.gmail.com>
 <20200306124349.hveii6rg7ygzl5gs@tomti.i.net-space.pl>
 <10c3d93a-ffd4-3cb0-07b3-776954c53d65@slint.fr>
 <CAEvUa7=j=ebm2GMaQDBOAmOEHzF5kfjO+G=4+=b1zwg22T5YEQ@mail.gmail.com>
In-Reply-To: <CAEvUa7=j=ebm2GMaQDBOAmOEHzF5kfjO+G=4+=b1zwg22T5YEQ@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 6 Mar 2020 22:02:27 +0100
Message-ID: <CAEaD8JMrMs=Gs3MbuYQia0FBS1FJoN3YPDdHTGy8RvpfQarWFA@mail.gmail.com>
Subject: Re: [PATCH v2 08/12] kern: Make grub_error() more verbose
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2a00:1450:4864:20::544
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
X-List-Received-Date: Fri, 06 Mar 2020 21:02:43 -0000

> It would be best to use a boot partition so the core.img space is
> reserved by the GPT, but I once wanted to tack i386-pc GRUB onto an
> existing UEFI GPT disk, so I wrote the commands that do what you're
> describing here:
>
> https://github.com/dm0-/installer/blob/master/examples/systems/fitpc.sh#L151-L178
>
Just use gdisk to add a partition into this 1MiB hole.  you only need
to ask it to reduce alignment.

