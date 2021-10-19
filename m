Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mcuVe-0003YK-WB
	for mharc-grub-devel@gnu.org; Tue, 19 Oct 2021 15:10:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:50684)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <schierlm@gmx.de>) id 1mcuVY-0003X3-6r
 for grub-devel@gnu.org; Tue, 19 Oct 2021 15:10:44 -0400
Received: from mout.gmx.net ([212.227.15.18]:36919)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <schierlm@gmx.de>) id 1mcuVP-0007dG-8P
 for grub-devel@gnu.org; Tue, 19 Oct 2021 15:10:42 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.net;
 s=badeba3b8450; t=1634670628;
 bh=a4AiJyNgLrwx2T3bdPJD2VzmASFH5RchiE0SP0PgHXo=;
 h=X-UI-Sender-Class:To:References:From:Subject:Cc:Date:In-Reply-To;
 b=RFPziTATBegIpF5dkpal6Wj5Fch8Pj+uADL4sGdoRu6JsUguNb6By3tDnd/lm81GR
 iLFrZHlKNGO+jmd54Lp4ikr22PDS4C00aeuBoKFuY3JW+LWZfpUNLHLXH1n1f8iZ9m
 hsYbSzyUxf9+SgWf2JjjwvoHAYMZSHRXdRm/bmg8=
X-UI-Sender-Class: 01bb95c1-4bf8-414a-932a-4f6e2808ef9c
Received: from [192.168.178.23] ([84.130.54.191]) by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1Mz9Yv-1myHFH0lnv-00wENS; Tue, 19
 Oct 2021 21:10:28 +0200
To: Glenn Washburn <development@efficientek.com>
References: <cover.1634625674.git.development@efficientek.com>
 <244f7f85841dacaa9eedbd85b6d1a2c8bb717a81.1634625674.git.development@efficientek.com>
From: Michael Schierl <schierlm@gmx.de>
Subject: Re: [DEBUG 1/2] misc: Allow selective disabling of debug conditionals
Cc: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>
Message-ID: <6cfaf195-5b65-9d2c-302a-717c5def4cb7@gmx.de>
Date: Tue, 19 Oct 2021 21:10:27 +0200
User-Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:78.0) Gecko/20100101
 Thunderbird/78.14.0
MIME-Version: 1.0
In-Reply-To: <244f7f85841dacaa9eedbd85b6d1a2c8bb717a81.1634625674.git.development@efficientek.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: de-DE
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:eupJvrMIhdNLs4y6DjmUVpTWsZMi6FwjmVjMnJMP605+ePiTmCX
 GiomWIVbOT3Rg6TQ8wROd83WLP0LcEC5yK9d9Wd0oK+LGWpmjbXVIV4Yno0eXvhg7cCupYJ
 +/sdN2V6WKZeCnJ6g0MaDsBM5fAoAc5Kubhz8kifTjJmKv9Q5Y15ag8niGNqNk+6eLAhq0y
 z6UmF1Y1Bu3h1iYfsR51Q==
X-UI-Out-Filterresults: notjunk:1;V03:K0:UfNm/JVFqsc=:FZyaiOYlI5J025sJlHYw0m
 T+JYhaWNKHdkS4KUXbgZVyemDLOCcUY2ja0YRFrP1of/Rf/tn+JUf1QW8kEfZp8gWfN8VROCY
 WmEP3zE66ITtAa15B3w18vj/GZkijb0ey61Gh9tolGWxRzr1VZECsaH7maQgxN8QdmWhwu7g8
 bJe0bGWUOGvEIgGhG6UlwNyu/Q1EK9Y/A/Vxk88xHkWjH07jR1bFhHhX2pQy7rqg2D9Jz7HkI
 C2FHYtUUjEWG+htSN/nLUaKiBHF77wgu3EDkN6F2M4Ewvj6I3TZPBJg6r1BwiVXkw1Pv/jco2
 pKPpZcXE55o3FYzxit9qJfWxPk4dioYSL4EjnIgI66EjLE6+OoTD2vW8C99BhmsJHHjV2g3bI
 mMg7gT5rhbCVu++cZSISSYsaQVHLozyBxn+HUXY3l8OHoZEntnWdlihYKTadyRWzEvDxfD+pp
 hCnTQfjPu8prjoP3D8uY7z+II79dnRnrHXkDsJB0Zw1FJzR7BKKadHrWrKr2GimxFsZrvJCjK
 ggUN6HB0gQxibKYCOnr4r/J3LtrQWZ7jNNQZwDnJ22adbulrdCcm1eRl1iae58xF++t4xjKrw
 sFWGIoBNrDo8SUH6PoVI+YklRr1QRd2wy/orK517xC3wYG+YoCt0KGrmloDU3hqrGeKnVzmgb
 GXft2Zx7DTLG7os8kYBNEkDlxKsA6jAirBFcmUgZbWPWScjfmwadXD2ufhxdRBweUoyuminU2
 3/FyFi9f56sFbFUtYGPpc+pulpev0E4IIhkc3I9Ieka7rCwY5euflRgggRqk1jgKwcx+1vUpX
 +a/xRvETe72n9jfecfhKF+TZdw8Tr8SSHreVBEVfGtUckzeTKWMc3x5SMbL9KelcRsSEtk47x
 Q3eA64+Z3+g5ai9b4cI6yKFoG/whzq475tS0XE5p828AdUOeODMFcWhWrEyCc7JSrFW0aQ8aJ
 DZyCR5r0wSeKKDo/koqam7/zXtwr4gTxIXSLRrxzuvOCiwwAtRjXUD5ug1AFHWSrH0+bw7Z1L
 aKkctjpi6eCK/x4SE94csyuwM0jifz9e+jRA92JZ5zqFMU18eo1u5bk+9kIPzlzn+1ruw2IAD
 Z3OuKS8iIw9iWw=
Received-SPF: pass client-ip=212.227.15.18; envelope-from=schierlm@gmx.de;
 helo=mout.gmx.net
X-Spam_score_int: -46
X-Spam_score: -4.7
X-Spam_bar: ----
X-Spam_report: (-4.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, FREEMAIL_FROM=0.001, NICE_REPLY_A=-2.074,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 19 Oct 2021 19:10:48 -0000


Hello,


Am 19.10.2021 um 08:47 schrieb Glenn Washburn:
>
> Note, only the first occurance of the conditional is searched for to
> determine if the conditional is enabled. So simply appending ",-conditio=
nal"
> to the $debug variable may not disable that conditional, if, for example=
,
> the conditional is already present. To illustrate, the command
> "set debug=3Dall,btrfs,-scripting,-btrfs" will not disable btrfs.

A sligtly bigger problem of the implementation is that


set debug=3Dall,-cryptodisk,-crypt,-disk

will only exclude cryptodisk, as the other two are found as substrings
first. Same for e.g. fs,xfs or ata,pata.

But it is probably the best compromise (both performance- and code-size
wise) when considering grub's built-in string functions, when parsing
this exact command syntax.

As there is no real advantage of both including and excluding
conditionals (with the exception of "all"), a pragmatic approach may be
to change the syntax, so that instead of

set debug=3Dall,-scripting,-btrfs

one has to specify

set debug=3D-scripting,btrfs

(i.e. if the first character of the variable is a -, the rest is a list
of excluded debug conditionals). So after comparing the first character,
you can skip it and use grub_strword on the rest.

But probably I'm missing something simple. :)


Regards,


Michael

