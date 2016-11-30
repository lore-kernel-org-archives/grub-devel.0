Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cC72o-0001L8-N9
	for mharc-grub-devel@gnu.org; Wed, 30 Nov 2016 10:43:38 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43318)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bjorn.forsman@gmail.com>) id 1cC72k-0001Hj-5i
	for grub-devel@gnu.org; Wed, 30 Nov 2016 10:43:38 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bjorn.forsman@gmail.com>) id 1cC72e-0005jZ-6J
	for grub-devel@gnu.org; Wed, 30 Nov 2016 10:43:34 -0500
Received: from mail-wm0-f42.google.com ([74.125.82.42]:38419)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <bjorn.forsman@gmail.com>)
	id 1cC72e-0005j6-07
	for grub-devel@gnu.org; Wed, 30 Nov 2016 10:43:28 -0500
Received: by mail-wm0-f42.google.com with SMTP id f82so223218954wmf.1
	for <grub-devel@gnu.org>; Wed, 30 Nov 2016 07:43:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:from:date:message-id:subject:to
	:content-transfer-encoding;
	bh=aycX3KcEZVp5NsIwfnkb12s+y5fPyoVr9GY0G0kaDcg=;
	b=KVXnXeiL0DSt/rzVoiyt4SRhwa6iWYsOmalIxC3ZTZquzTP2yeL4685kVBDQu+5muo
	dz95Vblpkv8yMx6pxMav4iLLDeBlGtUBJr/L8u73HWN3aKQ21xgBMXmok3auwjz5PcZA
	Vju+ykLT9fmx3MH8jXNhiVtvhkicuFe8fG7EoMPsKk7vbgYmicaxsa689bckJr3XySX/
	pCzAgiJibpp1YPpaod/alfpPQKu8y5IsRFPlKknWfHDeJiPmSuC+8QD4Qnwt73BfeiRu
	V3JLMr/ab7rHulGmyce3kZwyXCF4B4hB53jgUXj+VJyIfp21tqwe0lu3qsieTO6gB67d
	AAzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:from:date:message-id:subject:to
	:content-transfer-encoding;
	bh=aycX3KcEZVp5NsIwfnkb12s+y5fPyoVr9GY0G0kaDcg=;
	b=Q7I4bw7XwvDv8ZqhCVb3Y4m1S49Sd42ZLAf70HBoqSkuKTKHakegBF7uOWnyeaWjpM
	XxeoBGHvxq/T7pjp27iqpOXatJszSIe7A4Rm5oTo77SX4bvkmv0iy/uD/781C9YaTdHr
	TrlePOcLfg9dC3/g5ZPW2OG7aa4XXCUomM8n6kJKQ8o/8JHwvtKNKm0fFi69Lr9ysfu+
	BoDuya+AyZskAyolQc1Iw2jE59WwVC652LB9WJVHt/M6S/JTu0bsBs/zmmdHO4l7tiyr
	mvfE13VePrm+wApJ96WGHCGTS+CcnUZnoS3U16ERMmG0xE639K8gghKpwge3ajHzQf9D
	G8AA==
X-Gm-Message-State: AKaTC00zFAcEDBZuHSIKktjbR1vMn2oojnXk5lhcl3Ry7TsYBkg719IhvcXNsRUhf3QPM05Q9v8Vi1XJD0M9XA==
X-Received: by 10.194.59.98 with SMTP id y2mr28388113wjq.166.1480520546804;
	Wed, 30 Nov 2016 07:42:26 -0800 (PST)
MIME-Version: 1.0
Received: by 10.80.154.97 with HTTP; Wed, 30 Nov 2016 07:42:26 -0800 (PST)
From: =?UTF-8?Q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
Date: Wed, 30 Nov 2016 16:42:26 +0100
Message-ID: <CAEYzJUF9YiYaq+Gyecx87hU3j_rhKy4GVA7XqVe0RqeMR15guQ@mail.gmail.com>
Subject: GRUB stdint.h is "leaky"
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 74.125.82.42
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 30 Nov 2016 15:43:38 -0000

Hi all,

I noticed that grub-core/lib/posix_wrap/stdint.h leaks symbols. It
pulls in <sys/types.h>, which in turn pulls in <grub/misc.h>. And that
is how we end up with symbols like "grub_printf" from stdint.h.

That's not what I'd expect :-)

Best regards,
Bj=C3=B8rn Forsman

