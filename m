Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mcwMD-0004I1-GZ
	for mharc-grub-devel@gnu.org; Tue, 19 Oct 2021 17:09:13 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:47338)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1mcwMB-0004HW-0K
 for grub-devel@gnu.org; Tue, 19 Oct 2021 17:09:11 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124]:52490)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1mcwM7-0008E5-Hp
 for grub-devel@gnu.org; Tue, 19 Oct 2021 17:09:09 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1634677745;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=3vwtZjx0luGw4hKeOZtkgnq7a6djOHPGhmkG4XYk5lc=;
 b=hrLCb3YV9HigLk49I5hp65fkJQ+vgFZsmW7hTZd3JqdC+ARdv3cr9mkBCwL5iM6jAmaiOu
 NbHDAEy7CGY8ZmkMR1SFb7oW+1PZ4NqyJYKtt3Eq4plQelbq4GSu/WlGCaczNhJgLuLyfp
 a46xegcdVqJJ2tfgkQf/OB35N1c9gWo=
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-564-KLjTVm0nMgKZa3DeVG0YLg-1; Tue, 19 Oct 2021 17:09:03 -0400
X-MC-Unique: KLjTVm0nMgKZa3DeVG0YLg-1
Received: by mail-qt1-f199.google.com with SMTP id
 59-20020aed2041000000b002a78c85c668so794032qta.12
 for <grub-devel@gnu.org>; Tue, 19 Oct 2021 14:09:03 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:in-reply-to:references:date
 :message-id:mime-version;
 bh=3vwtZjx0luGw4hKeOZtkgnq7a6djOHPGhmkG4XYk5lc=;
 b=zCH2SfNSRPTPpu57pws41VzWKf7CbhKvGJo1PsJMxxUSWt2Hu5ZXT1YZZSWfnNIwhg
 x4lRU2EdHLuADQ/Ua1tW/OMgDzTLIiYfesdvhjzz/JSMJP5ziohkkIJm3tCYZxqLrL4N
 l0Al8XElrJUampG8fG96OlFZW5ON9Yxg53avUdZ4STqI9CvjG1keR0LMeejtWZ1h2txt
 j83QsPJDUs2wQCF3Fe/mqqORe9tkh2nENgs0sYCwylULnd1uQR6ey8esdfpZlzc3YwZQ
 IAtpFmk7W7Cym6wRHgnZlXKQjICLTsozn3C1kHxASB3FG0pPLJfEtzSRAABXj+hb0IcQ
 26Mg==
X-Gm-Message-State: AOAM532MNULh6pK+U4VYHMSmGk2pu8lxyHcWNtlrMktylShaRA6XJbW4
 4wtpmY68Uz4sPx9ezy487ENz5MTdvnG5X/24nVnYXh7BR+76jPfBXpOM0ZjpMFe6q2KB5tRGUn2
 8aTVddpqY7M8=
X-Received: by 2002:a05:622a:44b:: with SMTP id
 o11mr2632029qtx.359.1634677743370; 
 Tue, 19 Oct 2021 14:09:03 -0700 (PDT)
X-Google-Smtp-Source: ABdhPJw4gq4u0w9HEEHb0vm3onud+BJGXA+yDr7fVhUJwl8RkoJk6WjkM1qOuQ/Fu4MQAAIgqUb+qA==
X-Received: by 2002:a05:622a:44b:: with SMTP id
 o11mr2632001qtx.359.1634677743051; 
 Tue, 19 Oct 2021 14:09:03 -0700 (PDT)
Received: from localhost ([2601:184:4181:74c0:862e:5809:ed9e:e10e])
 by smtp.gmail.com with ESMTPSA id w17sm74349qts.53.2021.10.19.14.09.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 19 Oct 2021 14:09:02 -0700 (PDT)
From: Robbie Harwood <rharwood@redhat.com>
To: development@efficientek.com
Cc: The development of GNU GRUB <grub-devel@gnu.org>, Peter Jones
 <pjones@redhat.com>
Subject: Re: [PATCH 2/2] Make a "gdb" dprintf that tells us load addresses.
In-Reply-To: <20211015222557.4a578efe@crass-HP-ZBook-15-G2>
References: <20211011184843.137930-1-rharwood@redhat.com>
 <20211011184843.137930-3-rharwood@redhat.com>
 <20211012012916.2ebf5e6f@crass-HP-ZBook-15-G2>
 <jlg1r4nzg72.fsf@redhat.com>
 <20211015152455.0ca5412e@crass-HP-ZBook-15-G2>
 <jlgczo6f1oq.fsf@redhat.com>
 <20211015222557.4a578efe@crass-HP-ZBook-15-G2>
Date: Tue, 19 Oct 2021 17:08:59 -0400
Message-ID: <jlglf2o67tg.fsf@redhat.com>
MIME-Version: 1.0
Authentication-Results: relay.mimecast.com;
 auth=pass smtp.auth=CUSA124A263 smtp.mailfrom=rharwood@redhat.com
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: multipart/signed; boundary="=-=-=";
 micalg=pgp-sha512; protocol="application/pgp-signature"
Received-SPF: pass client-ip=170.10.133.124; envelope-from=rharwood@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Tue, 19 Oct 2021 21:09:11 -0000

--=-=-=
Content-Type: text/plain

Glenn Washburn <development@efficientek.com> writes:

> I don't think we need to agree (that is for you to agree that the issue
> I'm describing is something to be concerned about). However, like I
> said, I think we can both be satisfied by not leaving out the file:line
> and to prepend "\n" to "add-symbol-file" so that it will start on a new
> line. So I'll ask again. Is my proposal an acceptable modification for
> the need that you have?

No, this is what I was trying to explain.  There's one add-symbol-file
line per module.  If there's no file:line, you get something like this:

    add-symbol-file ...
    add-symbol-file ...
    add-symbol-file ...

This can be directly pasted into gdb.

Your proposal results in something like:

    dl.c:694:
    add-symbol-file ...
    dl.c:694:
    add-symbol-file ...
    dl.c:694:
    add-symbol-file ...

You can't easily copy-paste that into gdb.  It needs to be processed to
remove the file:line stuff.

Be well,
--Robbie

--=-=-=
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQJIBAEBCgAyFiEEA5qc6hnelQjDaHWqJTL5F2qVpEIFAmFvM+sUHHJoYXJ3b29k
QHJlZGhhdC5jb20ACgkQJTL5F2qVpELrsRAAgIVIigweg7ec/jFjzNTHxe6riZ0O
DC9yN1ZOw4UafU1N7Wi/tx3IiaZyW00OZDM9HAhBOYWza8lYeCrHxBJ8GQ561NSn
oaSbMW/VTpKcP6pc5CXNXjlG9nedsSX+c+ON4F3faRWoXy/Lrvp1WM1/1SBVEhgy
oI/LhAZznZMNWcM2VDi+W71VfYCSXCezTkfQI5keugaGg7HSjJ/A/PUGeLSpPtba
PNYt9KkvIZWOqdsmd1b+s6aJzpkxyHzX0VQc3G1gbI0RZGUdNM+p6Lj00biCTapC
HBcMqOWEVt7s5058JmoJNzGWloOvZewt/YiXRauvNJ6LTmIS49gc/tujm2ZQxAvy
dWMtxdM0QY6GT1GoOl9jm2OwSG4pjk47bR7w4IsvdEPW2vi5gM4EQTXvIjRXKzx/
p6Ysv3g8Y18qBQN5M/1OrQZ8MI/1CNcgOWd+7D/34fQJ4GgsNF6qNUfj4+F7k2g2
bIaSwar/s4BvXLSH8RKjMc6BQFIj2EJsZRrGWjFqF5nFtrgwKBTc0Wl8cNBSdkRE
EFJN0YAjadb1fJ2cv9w62Z6A2kkI0r1h/J74vaImBKHbIz3vTpVHD7SEsb7jeF2t
3yVLi3neUuTg5bLp7vrgEiREx6WQYxkjYO271ah8+gOi1XS26NVF1cW+UDswRXQq
qMkJng9CpvCI7Tc=
=EKyV
-----END PGP SIGNATURE-----
--=-=-=--


