Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1O0xfO-0008JO-DF
	for mharc-grub-devel@gnu.org; Sun, 11 Apr 2010 09:57:38 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1O0xfN-0008JA-1Y
	for grub-devel@gnu.org; Sun, 11 Apr 2010 09:57:37 -0400
Received: from [140.186.70.92] (port=53003 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1O0xfL-0008Iw-PZ
	for grub-devel@gnu.org; Sun, 11 Apr 2010 09:57:36 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <hramrach@gmail.com>) id 1O0xfK-0006UI-JT
	for grub-devel@gnu.org; Sun, 11 Apr 2010 09:57:35 -0400
Received: from fg-out-1718.google.com ([72.14.220.156]:65363)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <hramrach@gmail.com>) id 1O0xfK-0006U4-Eu
	for grub-devel@gnu.org; Sun, 11 Apr 2010 09:57:34 -0400
Received: by fg-out-1718.google.com with SMTP id d23so746025fga.12
	for <grub-devel@gnu.org>; Sun, 11 Apr 2010 06:57:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:from:date:x-google-sender-auth:received:message-id
	:subject:to:content-type:content-transfer-encoding;
	bh=cotYmdGhwr6FYtFV+UxMlIvs7TB+cyi+o9iatR286wQ=;
	b=U7bC86HvJvP1KB3WDN/DCCfYx/InUVl1y4h4oGCqel6HgJexgVMbIiQ1ugSyiHk8KO
	ftuNzWC3OSSgBVSUttVxcTGdZdWHZAM7M276OhjKE/90OBaE5/OoWy0ruIMs1EutVH8o
	mHYCcz43Zt/39V2Rxz0p/1s9uDiFjf+V0fMWY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:from:date
	:x-google-sender-auth:message-id:subject:to:content-type
	:content-transfer-encoding;
	b=K3sNSUs3b26pMsKcKF8HQAyZy6yA+Jj9sZzldA3AV4lEevNvK5Ttc/e+6Myl4wmf9G
	uLGVmsdLgFKAYiazinaQ2tcLP4yMgUmSMIVQb2bmzzTvr42zfMQVUdREyzdDZAAStcYX
	Q0L4yCfEY/8XkIHDQ21rQZhydU++gdGLfit0E=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.239.182.198 with HTTP; Sun, 11 Apr 2010 06:57:13 -0700 (PDT)
In-Reply-To: <4BBF9995.5000908@gmail.com>
References: <i2ka5d587fb1004080356gbf02706alf5d68ad090fe71a2@mail.gmail.com> 
	<4BBF9995.5000908@gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
Date: Sun, 11 Apr 2010 15:57:13 +0200
X-Google-Sender-Auth: 95743ed8a61c1697
Received: by 10.239.160.19 with SMTP id a19mr224386hbd.165.1270994253200; Sun, 
	11 Apr 2010 06:57:33 -0700 (PDT)
Message-ID: <i2oa5d587fb1004110657zb69c4ce3o856c980eee3f26ad@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Update builds broken
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 11 Apr 2010 13:57:37 -0000

2010/4/9 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> Michal Suchanek wrote:
>> Hello
>>
>> When the source is updated rebuilding grub fails.
>>
>> The build descends into the source directory (..) to remake something
>> but fails nonetheless.
>>
>> Either these rules to descend into source directory are useless and
>> should be removed or they are broken and should be updated to actually
>> bring the source into buildable shape. Note that running autogen.sh in
>> the source directory manually fixes the issue.
>>
>>
> I've applied my old maintainer-clean patch which fixed a problem in
> RMKFILES evaluation. This might be related. Please retest

Not helping.

When you revert to something like 1.97, build and revert to current
again and rebuild the build fails. Maybe it will fix building revision
*after* the patch but there is no way how to test that because the
failure only occurs ofter major changes - probably adding and removing
sources.

Thanks

Michal


