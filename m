Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bZgLv-0004nk-GS
	for mharc-grub-devel@gnu.org; Tue, 16 Aug 2016 11:32:31 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59085)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1bZgLt-0004ms-Ki
	for grub-devel@gnu.org; Tue, 16 Aug 2016 11:32:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1bZgLp-0002Tf-Iz
	for grub-devel@gnu.org; Tue, 16 Aug 2016 11:32:29 -0400
Received: from mail-wm0-x22b.google.com ([2a00:1450:400c:c09::22b]:37836)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1bZgLp-0002TT-C5
	for grub-devel@gnu.org; Tue, 16 Aug 2016 11:32:25 -0400
Received: by mail-wm0-x22b.google.com with SMTP id i5so175856881wmg.0
	for <grub-devel@gnu.org>; Tue, 16 Aug 2016 08:32:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:from:date:message-id:subject:to;
	bh=QiFR0za5+reQ71pprL+wJcNLS87QBChg9DmV7xl3g+0=;
	b=SbsE3qBbMRdRjl/95SSYUC4upHr5IWpO40TNOoo/1wYBXuk3LohpL54/YLhpeM6lJM
	RGapYTuWdKZsa2UYs4p0/p1prqbtSdS4qLHPwJssFMTUcPqIr47E41XpGcwR7eUTbR6g
	SkEfHk28+Jk9purCKif47uzdlalDROVqG4gHXESDYsJh9FpvgK/OiXY7vx65m2LDOVnA
	NrNZOk7pBTveQsrB9VFUTizJhxzPlMa7uv2kCgOIqfpd8beG9lnp3w/oWqa9I6E5TRds
	JQitNmV/N5VxNczvInFBhhntE7KO2v32416n6J9/fs0IGQdPAiVPrCzKMOODeJrda88z
	4enA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
	bh=QiFR0za5+reQ71pprL+wJcNLS87QBChg9DmV7xl3g+0=;
	b=fFsl1+pgCwxsqzo+WyPZSvl0ciepvr5nnrVFT9J87xJarFWeVkKEfIOa3UV9tDnhTv
	ERUyvJU7URc64i/7uwsRBAVEzX3Od41JkIPSn4PyPTfwiCMIHelZElDJWfLOZdAx8F41
	Sk5RhtTlyyXvBqZg1qLvdF8+TWmutvJPPg2SY6IZQpTOT6X8tFA3jfGKBQtOuZoQC694
	bA7fwzsnSn2cR4tbOcyPbBoje5CR2PdBxQ9dke3rDvsiT2j51If49DxUx3NXLOw4stoI
	SkuFD0tt+Gglzm45RYWodR6LzpFIlis4AuffaUj+I0yVnjoRVnPIVSrqWygViSPH2C8B
	1d2w==
X-Gm-Message-State: AEkoouthDY0RSkvMC+dGceYU/nWm7jX4OHiJ3C6SLFCSSP8vBkBqE7bUDjl+yG0AiLkkh52eqwgBXkpFqCFRCA==
X-Received: by 10.25.142.204 with SMTP id q195mr6455747lfd.220.1471361543807; 
	Tue, 16 Aug 2016 08:32:23 -0700 (PDT)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 16 Aug 2016 15:32:12 +0000
Message-ID: <CAEaD8JPc3R=rY5mZE_WQ87KDu7ERr6R=iuvOtwLafNM1eqXSWQ@mail.gmail.com>
Subject: New maintainers
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a11401b0827a969053a320ecc
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::22b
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
X-List-Received-Date: Tue, 16 Aug 2016 15:32:30 -0000

--001a11401b0827a969053a320ecc
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hello, all. I=E2=80=99m delighted to announce that Daniel Kiper, Alexander
Burmashev and Alexei Borzenkov have accepted to become co-maintainers of
GNU GRUB.
This is great news. In last 2 years my availability was limited and GRUB
has suffered a lot from this. I tried to find skillful volunteers to help
with the situation but unfortunately this was a very difficult task. Now
that it=E2=80=99s done I ask you all to give them a warm welcome in this di=
fficult
task and all the support.
I=E2=80=99ll be around to help with maintaining and will stay co-maintainer=
 for
near future. If you have think you need me personally for anything feel
free to CC me directly. I=E2=80=99ll also be communicating with Daniel, Ale=
x and
Alex behind the scenes extensively.

Warm welcome and thank Alex, Alex and Daniel for taking on on this
difficult task
Vladimir

--001a11401b0827a969053a320ecc
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hello, all. I=E2=80=99m delighted to announce that Daniel Kiper, Alexander =
Burmashev and Alexei Borzenkov have accepted to become co-maintainers of GN=
U GRUB.<br>This is great news. In last 2 years my availability was limited =
and GRUB has suffered a lot from this. I tried to find skillful volunteers =
to help with the situation but unfortunately this was a very difficult task=
. Now that it=E2=80=99s done I ask you all to give them a warm welcome in t=
his difficult task and all the support.<br>I=E2=80=99ll be around to help w=
ith maintaining and will stay co-maintainer for near future. If you have th=
ink you need me personally for anything feel free to CC me directly. I=E2=
=80=99ll also be communicating with Daniel, Alex and Alex behind the scenes=
 extensively.<br><br>Warm welcome and thank Alex, Alex and Daniel for takin=
g on on this difficult task<br>Vladimir

--001a11401b0827a969053a320ecc--

