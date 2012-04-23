Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SMDi9-0003kS-2o
	for mharc-grub-devel@gnu.org; Mon, 23 Apr 2012 03:29:25 -0400
Received: from eggs.gnu.org ([208.118.235.92]:34251)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1SMDi3-0003k5-VW
	for grub-devel@gnu.org; Mon, 23 Apr 2012 03:29:24 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1SMDi0-00008J-Bm
	for grub-devel@gnu.org; Mon, 23 Apr 2012 03:29:19 -0400
Received: from mail-vb0-f41.google.com ([209.85.212.41]:55890)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1SMDi0-00007T-53
	for grub-devel@gnu.org; Mon, 23 Apr 2012 03:29:16 -0400
Received: by vbbey12 with SMTP id ey12so9672798vbb.0
	for <grub-devel@gnu.org>; Mon, 23 Apr 2012 00:29:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=z4yiO3K8QOpkcjgUP1NOHy0vP++i8Q66/m/R/Pwbgb4=;
	b=d0YU5adX55TFlUugN6ad6mfUJqv/GJWaGRmmrp9YcAfiLskKLdoGpiBOf33ZbLCBUR
	W2kxrIdEM/vwYVGwtVz0TNcn3Z9kQ/o35Nm4NiJ7azb1ZS1fkl4piZh0CG/xkH+rKmFK
	3Gn3yX7QokrUDw9rmR85p9yZdD0Lxr66stN8U+gHNrcYgDzIAko5Fm2HkFKBUtt8ZgRy
	Qvkxq2YJu1K0pk2EQjAbmVDc+Oy0RnlfuocWHE9yBQOKoP88TNApZdKUvhHkmlochYbL
	NpCKw7SvYDr1bTLrB1ehkk5J0Qa99iWwjiHEjwK/YBmTPfCtPtrGENk6xdVKg8Jbk2Qg
	lM/Q==
MIME-Version: 1.0
Received: by 10.52.100.9 with SMTP id eu9mr12938596vdb.28.1335166153614; Mon,
	23 Apr 2012 00:29:13 -0700 (PDT)
Sender: mchang.novell@gmail.com
Received: by 10.220.221.130 with HTTP; Mon, 23 Apr 2012 00:29:13 -0700 (PDT)
In-Reply-To: <4F915EDE.4070508@gmail.com>
References: <20120420114048.GA31890@linux-dsax.tai.apac.novell.com>
	<4F915EDE.4070508@gmail.com>
Date: Mon, 23 Apr 2012 15:29:13 +0800
X-Google-Sender-Auth: jA4DsXTKcyfFOdR1zg5jv89KU7A
Message-ID: <CAOx4COV-P+PfhDKVsEF9vjd4BoiKFo-QFNJvT6qMd+vwSC7ypg@mail.gmail.com>
Subject: Re: [PATCH] fix grub-probe fail on by-(id|uuid|path) device names
From: Michael Chang <mchang@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=Big5
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.212.41
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 23 Apr 2012 07:29:24 -0000

I'm cherry picking your patch into our package and will let you know
once I found any problem.

Btw, When I'm working on this, I'm not sure the *is_part =3D 1 should
also be set somewhere after devmapper_out: ? Please correct me if I'm
wrong.

devmapper_out:
      if (! mapper_name && node)
        {
          /* This is a DM-RAID disk, not a partition.  */
          mapper_name =3D dm_tree_node_get_name (node);
          if (! mapper_name)
        grub_dprintf ("hostdisk", "%s has no DM name\n", path);
        }
+     else
+       *is_part =3D 1;

Thanks a lot for babysitting my patch. :)

Regards,
Michael

=A6b 2012=A6~4=A4=EB20=A4=E9=A4U=A4=C89:04=A1AVladimir '=A3p-coder/phcoder'=
 Serbinenko <phcoder@gmail.com> =BCg=B9D=A1G
> On 20.04.2012 13:40, Michael Chang wrote:
>> This patch fixes grub-probe fails on probing devices under
>> /dev/disk/by-id and other similar mount-by alias names. The method
>> used to determine the whole disk is by it's name without numeric
>> character end, but this may be wrong for the by-(id|uuid|path) names
>> as they are not necessary ended without numeric character. For
>> instance, my disk was named
>> "/dev/disk/by-id/ata-WDC_WD1600BEKT-60V5T1_WD-WXK0A69Y4761".
>>
>> The fix is use resolved link to kernel device names (like /dev/sda)
>> instead of these alias names.
>>
>> Downstream bug:
>> https://bugzilla.novell.com/show_bug.cgi?id=3D757746
>>
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>
> --
> Regards
> Vladimir '=A3p-coder/phcoder' Serbinenko
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

