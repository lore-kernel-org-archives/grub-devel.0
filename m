Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pNFYO-0004yI-7a
	for mharc-grub-devel@gnu.org; Wed, 01 Feb 2023 11:01:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1pNFYL-0004y1-UI
 for grub-devel@gnu.org; Wed, 01 Feb 2023 11:01:41 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rharwood@redhat.com>)
 id 1pNFYJ-0006Fi-QM
 for grub-devel@gnu.org; Wed, 01 Feb 2023 11:01:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1675267295;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=3wTpO7lXGIs9pNT855G7VnDIMDMv/ZNdYuF+ISFFwaI=;
 b=Chf8ZTHBFSLzG/u81O56jMtSaHLJp/9Dy8aMZ+gKPo/8Q/cD6cGO+UIijYBw0cgipyphII
 33kBk7OJftPqjJiV81PNkN2VRdyfoIR0D7XTY6MctMOJKti1RSgo7bpb7yN2CTXBgK2QMI
 Wly5W5lFa0L6iOKgQNbWMoYYCdum/Go=
Received: from mail-io1-f69.google.com (mail-io1-f69.google.com
 [209.85.166.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_128_GCM_SHA256) id
 us-mta-62-EXR3Dmw9M5W-3q_5v7x9hA-1; Wed, 01 Feb 2023 11:01:32 -0500
X-MC-Unique: EXR3Dmw9M5W-3q_5v7x9hA-1
Received: by mail-io1-f69.google.com with SMTP id
 x12-20020a5d990c000000b00707d2f838acso10573849iol.21
 for <grub-devel@gnu.org>; Wed, 01 Feb 2023 08:01:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=mime-version:message-id:date:references:in-reply-to:subject:cc:to
 :from:x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=3wTpO7lXGIs9pNT855G7VnDIMDMv/ZNdYuF+ISFFwaI=;
 b=0y8EXyyKdKNL4R12P1MpPJ9MBZ38zD27Z5NaPGgDxWkhpmehxeD5groN6GzECNqz7m
 gD27XNx7VBDcG99E93qKXNRbft5NiomItyNtq/0XgkCvaNR7iDazKquVl36DS96Wre6p
 7ZKP+nV5qtFNjYtdaD5aVTSfOpeNh4o7SuoEqO/PV4wUkpoFDUnV9pf66BWgLWAk1IWT
 zBABtaSzAHaw+ruqTEl+qsNROecifneSIFK3ubtO+WX5NYx3r/KXr49kVXcJwFFR7dbj
 rR2YtLzo1YM+HnYgUL/iYFu00NFZ911JALrk7J8vXrYcg29jpF0gpdz7nmbLCdoy8vQ/
 aW8w==
X-Gm-Message-State: AO0yUKUJVYfxH6CM6bBQVFDvy8JNN/HomFV7c/qx2lfz2R19VWTSbxk2
 ItfCkqqCV+tDiLM8+GXPrTR8CpdV5O3ihiphLrb6rc/cZssSCDeNd8uwOvwiWBx8yLNGvKap9dp
 /UxX6ThQ6WbU=
X-Received: by 2002:a05:6e02:12ef:b0:310:fc22:725e with SMTP id
 l15-20020a056e0212ef00b00310fc22725emr2580738iln.27.1675267291394; 
 Wed, 01 Feb 2023 08:01:31 -0800 (PST)
X-Google-Smtp-Source: AK7set90Z1YotDBAQL4/0bOfx+TgjgfAlkG5Z6061/cdHB74kMJYqGzPO993aYgE0vm4LyS7krLh0Q==
X-Received: by 2002:a05:6e02:12ef:b0:310:fc22:725e with SMTP id
 l15-20020a056e0212ef00b00310fc22725emr2580677iln.27.1675267290771; 
 Wed, 01 Feb 2023 08:01:30 -0800 (PST)
Received: from localhost ([2600:4040:520a:8800:7d1c:f0a7:5c44:ed0e])
 by smtp.gmail.com with ESMTPSA id
 d10-20020a05620a204a00b006fef61300fesm4259584qka.16.2023.02.01.08.01.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 01 Feb 2023 08:01:30 -0800 (PST)
From: Robbie Harwood <rharwood@redhat.com>
To: Stefan Berger <stefanb@linux.ibm.com>, grub-devel@gnu.org,
 dkiper@net-space.pl
Cc: development@efficientek.com, diegodo@linux.vnet.ibm.com, dja@axtens.net,
 sudhakar@linux.ibm.com, nasastry@in.ibm.com, Stefan Berger
 <stefanb@linux.ibm.com>, Avnish Chouhan <avnish@linux.vnet.ibm.com>,
 AVNISH.CHOUHAN@ibm.com
Subject: Re: [PATCH v3 4/6] ieee1275: implement vec5 for cas negotiation
In-Reply-To: <20230130191621.3518274-5-stefanb@linux.ibm.com>
References: <20230130191621.3518274-1-stefanb@linux.ibm.com>
 <20230130191621.3518274-5-stefanb@linux.ibm.com>
Date: Wed, 01 Feb 2023 11:01:27 -0500
Message-ID: <jlgzg9x9xyg.fsf@redhat.com>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="=-=-=";
 micalg=pgp-sha512; protocol="application/pgp-signature"
Received-SPF: pass client-ip=170.10.133.124; envelope-from=rharwood@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Wed, 01 Feb 2023 16:01:42 -0000

--=-=-=
Content-Type: text/plain

Stefan Berger <stefanb@linux.ibm.com> writes:

> +    .vec5_size = 1 + sizeof (struct option_vector5) - 2,
> +    .vec5 = {
> +      0, 0, 0, 0, 0, 0, 0, 0, 256
> +    }

Hi Stefan and Diego, are you able to speak to vec5 setting?

I have been talking with Avnish Chouhan (CC'd) downstream and requested
they sync with you, but this patch doesn't seem to have their changes.

They have proposed two different changes.  The first, which I'm
currently carrying, is
https://github.com/rhboot/grub2/commit/c2e640266247e3e0d3268f5ef20a734f5800f577
which sets

    .vec5 = { -1, -1, -1, -1, -1, -1, -1, -1, 256 }

while the latest proposal is
https://gist.github.com/frozencemetery/b36d8ee9b6282645fac52bf5a010b439
which sets

    .vec5 = { 0, 192, 0, 128, 0, 0, 0, 0, 256 }

Obviously I can't ship all three at once.  As I'm not an expert on cas,
could you all please unify this into a single suggestion we can ship
upstream and down?

(If it helps, I believe these are IBM bugs
https://bugzilla.linux.ibm.com/show_bug.cgi?id=200825 and
https://bugzilla.linux.ibm.com/show_bug.cgi?id=200213 )

Be well,
--Robbie

--=-=-=
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQJIBAEBCgAyFiEEA5qc6hnelQjDaHWqJTL5F2qVpEIFAmPajNcUHHJoYXJ3b29k
QHJlZGhhdC5jb20ACgkQJTL5F2qVpEJuWQ//c463dmLnTdD+VYWvGS+uhAVRu+Oe
JIBTCYUYqYPDHr6mYvTooCjQSOeczUGs4mee29ULkFnVkVnsxcZRXVvhQTwKxflx
1VR75hF1bIfEdZORbHOfV1ladj2YwyzgdBXy1Jg1KyJ9jrzL1xg6tBrLurPYi784
8zznJVF+cDAmT3fMWP3fD7Cpg+18rmygLl5szArbDkQk2c85O0xCA5q0XoF7pQgO
lewMzR09T1Yc8cN/dMRpxQkURTAXtG8a8CtSNtRXHAllq063tlSu+/iynq1YDIF6
a5vJcRTgbX7yKoheMar3d01Hj1qTpR+jho4iqM+kpvh3lX+1cvBFJlmFCcvU1lEe
o+UDnJOgO55hz3MQdXvKjdnXn5qjBxkF/frT4zA9baDBCoDHJnNMji5dy6K3MoAx
Oio2PfAjDyGlnsVVqDL/KzKrLty0L2tPltHGfBuCM3Xk1SW9KsDNffpKXevgVj/S
Txit+ADjRO8JZtD9nAg9RgWuii+1T1hPEwj+OHjUqSlHTI8wOr/cJVe5CJFyLWnG
Sa0Howu3ZiyYje+ST3Y+x8yGXu42q++9fMmNGWPwGyTC+dmdAUCv27gdVO07AjbD
qfL9ghSPWMTKZUTS6+wFn5iPFUAkQtHT440dfX1Acy8LItqX9PrO/SiiJXHn2wwL
Dr6pCr1EmJbEF8A=
=4kA/
-----END PGP SIGNATURE-----
--=-=-=--


