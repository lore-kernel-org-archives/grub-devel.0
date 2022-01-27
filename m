Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nD8Zg-0006Ut-Hc
	for mharc-grub-devel@gnu.org; Thu, 27 Jan 2022 12:28:44 -0500
Received: from eggs.gnu.org ([209.51.188.92]:45286)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1nD8Zd-0006OT-Lm
 for grub-devel@gnu.org; Thu, 27 Jan 2022 12:28:42 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124]:52804)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1nD8ZX-0006ra-61
 for grub-devel@gnu.org; Thu, 27 Jan 2022 12:28:40 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1643304512;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=FHq3Y4Qh1wG304/EUosh2ho+g/Mx/vQLKAJTJocku98=;
 b=XHXil/vslC7U9qlBmVAjfn43q4nMIPNiP6HPHspV2J5nmVxiv228HjQ/LDT6R+0sUEwST/
 AyQoR7H/9blLQHzTuNAWwYNNXXKHbK2sbX+L9X5ojOZ9t/AxlYsvY/jX5CxHtTzgCLd3LW
 uoJw/WlUtIEKL+DR0JeykcipHx4pLwg=
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com
 [209.85.160.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 us-mta-126-NxZinyDuN9CNBWRbh5LQ0A-1; Thu, 27 Jan 2022 12:28:31 -0500
X-MC-Unique: NxZinyDuN9CNBWRbh5LQ0A-1
Received: by mail-qt1-f198.google.com with SMTP id
 e14-20020ac84b4e000000b002cfbbdf8206so2722942qts.10
 for <grub-devel@gnu.org>; Thu, 27 Jan 2022 09:28:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:in-reply-to:references:date
 :message-id:mime-version;
 bh=FHq3Y4Qh1wG304/EUosh2ho+g/Mx/vQLKAJTJocku98=;
 b=u4CSDNXUPiUoQ0GTRX/QVcbKmiqv0sXk0Uig6g8q/FZ3+PikdsJ6FfuOlIHJH/Eyev
 n9yeUge3bfW+uGTL5BI6fDWuS+hvvfc+1PUcflEoHvHk8WWv4r08i8NbebgkQlvtZmoT
 y/9Rowg7mE06yqsUE/83lxusw+K1SUzNEW2rY2ymPbqckW9L5KB3DSvn3niwTF47CW4G
 e59gxX23/B9tUEKiae5mBPEEVM8vdptwZqJhbhSgoMb9sVN4NY2R/0DO+jmxPZL9OwMP
 8dpK4iDx6pqyJJkmfF4jsre9cjSgAsFAbEK3kLpDecLrA7Z/4odm9vEyazomuO8FNk8o
 RQ9A==
X-Gm-Message-State: AOAM532gL7PU1UOrYmxZmlmDdh8MfEgTgXzW8ywoKUVMJ9K6S9ok5gqe
 4hjgIIaZcLDHFd3KDDq+7gWIfgfcPd6fGZwtpaNUzpdRYCkfbgSq5t5qxFTmWNyrQCEAnQiCVi0
 g1CTaJ1ez9lk=
X-Received: by 2002:a05:6214:2aad:: with SMTP id
 js13mr4696581qvb.32.1643304510216; 
 Thu, 27 Jan 2022 09:28:30 -0800 (PST)
X-Google-Smtp-Source: ABdhPJzKq/MbirIf8+i1saaiaZ36WVWQYdKDHrKaMoKl2ib+0iJ5ATT1+JjT4McUU7CeWlfiU86+3Q==
X-Received: by 2002:a05:6214:2aad:: with SMTP id
 js13mr4696543qvb.32.1643304509604; 
 Thu, 27 Jan 2022 09:28:29 -0800 (PST)
Received: from localhost ([2601:184:4181:74c0:862e:5809:ed9e:e10e])
 by smtp.gmail.com with ESMTPSA id r7sm1512424qti.69.2022.01.27.09.28.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 27 Jan 2022 09:28:29 -0800 (PST)
From: Robbie Harwood <rharwood@redhat.com>
To: development@efficientek.com
Cc: The development of GNU GRUB <grub-devel@gnu.org>, dkiper@net-space.pl,
 darren.kenny@oracle.com, ps@pks.im, dja@axtens.net
Subject: Re: [PATCH v2 0/4] Update gnulib and drop patches
In-Reply-To: <jlgo83xunxv.fsf@redhat.com>
References: <20220126220912.84413-1-rharwood@redhat.com>
 <20220126205548.7054a4ff@crass-HP-ZBook-15-G2>
 <jlgo83xunxv.fsf@redhat.com>
Date: Thu, 27 Jan 2022 12:28:26 -0500
Message-ID: <jlglez1ulz9.fsf@redhat.com>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="=-=-=";
 micalg=pgp-sha512; protocol="application/pgp-signature"
Received-SPF: pass client-ip=170.10.133.124; envelope-from=rharwood@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -29
X-Spam_score: -3.0
X-Spam_bar: ---
X-Spam_report: (-3.0 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.159,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Thu, 27 Jan 2022 17:28:42 -0000

--=-=-=
Content-Type: text/plain

Robbie Harwood <rharwood@redhat.com> writes:

> I could be wrong, but I'm actually not sure this affects grub at all.
> We're not translated, which I think means that every character we put in
> a help string will fit in a single byte under UTF-8.

(Just a note that I am in fact wrong about this - grub is translated.)

Be well,
--Robbie

--=-=-=
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQJIBAEBCgAyFiEEA5qc6hnelQjDaHWqJTL5F2qVpEIFAmHy1joUHHJoYXJ3b29k
QHJlZGhhdC5jb20ACgkQJTL5F2qVpELnFRAAvc7UyQyRH52XySgQUFJRLNH58dss
8Pzl1AiFhqkjQoHBOus6tBKIfk08eVSXjN11FXTzvqrtplhTb/oqB0m9CR2IZuAz
SMUIQcH4W63Fr0PRvGZP971LTJdZLhkH/rYItZgf+vb4q07V7MY16xFWb8elY29m
OTiHmSWmUkSLwmX+XTcGv5q42oHMuv+y1emc24WNa9gT/6gB0ceiNNmsulzDMRSP
+87MQ91qTEkWtTo3wdceJNrS+Nsq/n1yLHgY8BreF8sVbifX9TLlA00h7SU0dM9a
wc1olXivyvxpacI1dThs7Vh7iUcklaqstNRd4FE6N+sG4dJj4gZY+PwxZFUCTRg2
EEEiPj3F8nfMyflC1KDQw4M5mLq+vaZrsPi60dbI5Euf7HxGC+PPCP4D/HiL5mmc
c1lNFKnEhv3t4kcuweOhRLjalYGr3+/gVDbBteYJPSnXRaZPx5mTxMGf1CaptnC9
RpO3qC2y/myIcNxRhZxk6ucV6C1JsnGcMD3qyD8H6q2A6aJ0HyX5zfnCKdoOkQOk
pinfsM2uDghQ8LufiJPN8Dh5d/yyy5iUuwfbQwB5dS1ljLZHmYYMbon+1mT/W63Q
b9QMPrAjI0VzCbHitH0u4kg9TGFC9htUdi35YbjG9kt3WMv+b1kLgZQ9KpkbH9bD
Bp47RhmCt/JiZrg=
=qMTe
-----END PGP SIGNATURE-----
--=-=-=--


