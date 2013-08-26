Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VE0I5-00046t-S3
	for mharc-grub-devel@gnu.org; Mon, 26 Aug 2013 13:09:21 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59943)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1VE0I2-00045u-Cw
	for grub-devel@gnu.org; Mon, 26 Aug 2013 13:09:20 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1VE0I0-0004SL-PF
	for grub-devel@gnu.org; Mon, 26 Aug 2013 13:09:18 -0400
Received: from mail-ob0-x232.google.com ([2607:f8b0:4003:c01::232]:46052)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1VE0I0-0004SC-HX
	for grub-devel@gnu.org; Mon, 26 Aug 2013 13:09:16 -0400
Received: by mail-ob0-f178.google.com with SMTP id ef5so3474006obb.23
	for <grub-devel@gnu.org>; Mon, 26 Aug 2013 10:09:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=OcTMU1rn2/+l+xkKRBMzo5yPfKuo9gYG4okz/B+rqq8=;
	b=oJ+WgShzgh146erAJ6mxDUb6rHapE9eixhbs84yYUrcsaVhEAHzFEUwCF/FmvRsmIy
	yJliy37F8pEVei1ExIyfRUk7uDwumYet7OFcy9wl21zg/FP34mb49GeACnubrSvARhJB
	zrKb+b93c6N/4KI4XC3T4/GCs9F1lCJBCwRXOPQNMQRnDBsX+QrfeFOUrK8wroH8BW3J
	MgTJuXwkPwtiO7GojPXmJZv3Mgj0Sz4eM6Oh9AnIEeH7CQSN6R0gbq5pW/6lNjALPEXV
	MW0PIcSk0m8u97l+50i/eC+SdBqLa08jeYKtZcaKx2OLxP8adsJk0PwLJqa7KjSjXomp
	xERg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=google.com; s=20120113;
	h=x-gm-message-state:mime-version:date:message-id:subject:from:to
	:content-type;
	bh=OcTMU1rn2/+l+xkKRBMzo5yPfKuo9gYG4okz/B+rqq8=;
	b=OAMYzlSv+e3O2yK53oQIbnX2g2JvMsP9a5P5piy1CuEiGPaVvuVd1hM1IQfKMtpXBy
	XNgLt3gNeZDsJHrLTRTNw3ciLe6LyR8znHAhLz7v3VBg+ApdQZN97da72ZOUwEC0h08N
	B/MQ5mLrJDkHz8jCptI5QkSYPLDMrppb4qp+UhnTn7IgcVr8P9BddfmQodSBvLLENvyS
	Tl5INBjkfP7KaCZuqO/ChV31SK1H7kNoq1cRap23fwzgjPiW2wMW9rRwa89kWkRp5i3l
	j+J7i1erJZdluLdUBz0QIW81yGUINR3xXzEQUtcn6czNHAOnX4Gna8ZhO7XvCfZMahid
	ejjA==
X-Gm-Message-State: ALoCoQlW/97LJ+K3/Vn2IF+0mIAz6HqCcqIKU+MVgBHHkL6/HTnvtKv/8Aw67XPux6lKGvPnupsEj5auu4881tH+01TNu9bUX7Nu+r8UYa02k2HjUo7IA9c5d1Zm2oc2L3CgZbOh15WjWcd42oRjwULTqCketI46OZb9GoLFTydTAyoX+7tZPjcHris/CltIstuxw7xxNe7O
MIME-Version: 1.0
X-Received: by 10.60.51.196 with SMTP id m4mr14961835oeo.1.1377536955571; Mon,
	26 Aug 2013 10:09:15 -0700 (PDT)
Received: by 10.182.111.161 with HTTP; Mon, 26 Aug 2013 10:09:15 -0700 (PDT)
Date: Mon, 26 Aug 2013 10:09:15 -0700
Message-ID: <CADtfRCWrxr57Eu4g6t3T9eeuHt=n-mPV_MSyU7W0ZZh-t_Ms9g@mail.gmail.com>
Subject: Proposal to enable savedefault, one-shot reboot,
	etc with check_signatures=enforce
From: Jonathan McCune <jonmccune@google.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=001a11c30920e6fe8004e4dcd072
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c01::232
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
X-List-Received-Date: Mon, 26 Aug 2013 17:09:20 -0000

--001a11c30920e6fe8004e4dcd072
Content-Type: text/plain; charset=ISO-8859-1

Hello,

First, thanks for adding signature checking capabilities to grub!

However, on a machine that has two or more valid signed kernels, there is
currently no way to support savedefault, attempt a one-shot boot, etc. This
is because, with check_signatures=enforce, only a properly signed grubenv
file will be loaded (by commands load_env and save_env (save_env reads the
file before overwriting it)).  Even if it were possible to write to grubenv
while check_signatures=enforce, that new grubenv would not load
successfully since the signature would be invalid over the modified file.

I propose the following resolution:

Fully parsing an untrusted grubenv file is probably too risky, because
logic would be necessary to prevent critical environment variables (e.g.,
check_signatures itself, or prefix, or ...) from being overwritten by
values in the grubenv file.  This seems like it would lead to an overly
complex set of rules about what variables can or cannot be modified.

So, instead of storing name=value pairs in an untrusted file, what about
just storing a single environment variable's value in a file?  This way,
the environment variable name that is (possibly overwritten) written on
load can be specified in the signed, verified config file (grub.cfg).  An
arbitrarily malicious 'value' in the file could only impact the value of
the environment variable of interest.

I further propose constraining both the name and value for such commands to
a safe subset of allowable characters (since right now some potentially
dangerous characters are legal in the name of grub environment variables --
think of bobby tables).  Perhaps [A-Za-z0-9_] (upper and lowercase letters,
numbers, and underscore).

This would result in the addition of two new commands:

load_env_untrusted [VARIABLE_NAME] [PATH_TO_FILE]
save_env_untrusted [VARIABLE_NAME] [PATH_TO_FILE]

load_env_untrusted would assign to the grub environment variable
VARIABLE_NAME the first 0 or more bytes of PATH_TO_FILE that comply with
the [A-Za-z0-9_] policy.

save_env_untrusted would write the first 0 or more bytes currently assigned
to VARIABLE_NAME and that comply with [A-Za-z0-9_] into the file
PATH_TO_FILE, followed by a terminator.  I propose using newline '\n' as
terminator to keep the file ASCII and human-readable.

These commands (load_env_untrusted, save_env_untrusted) would be invoked
from a signed, verified grub.cfg.  The name of the environment variable
that is modified or stored is controlled only by the signed, verified
grub.cfg.

I propose that the file that is read or written must already exist and must
be exactly 1024 bytes in size, just like the existing grubenv.  This minor
amount of wasted space (since I presume most legitimate environment
variable values will be significantly less than 1024 bytes, e.g., a few
bytes in the case of savedefault storing a small integer) is basically
harmless.

If these ideas are agreeable I will follow up with a patch that implements
this functionality.

Thanks!
-Jon

--001a11c30920e6fe8004e4dcd072
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Hello,</div><div><br></div><div>First, thanks for add=
ing signature checking capabilities to grub!</div><div><br></div><div>Howev=
er, on a machine that has two or more valid signed kernels, there is curren=
tly no way to support savedefault, attempt a one-shot boot, etc. This is be=
cause, with check_signatures=3Denforce, only a properly signed grubenv file=
 will be loaded (by commands load_env and save_env (save_env reads the file=
 before overwriting it)). =A0Even if it were possible to write to grubenv w=
hile check_signatures=3Denforce, that new grubenv would not load successful=
ly since the signature would be invalid over the modified file.</div>
<div><br></div><div>I propose the following resolution:</div><div><br></div=
><div>Fully parsing an untrusted grubenv file is probably too risky, becaus=
e logic would be necessary to prevent critical environment variables (e.g.,=
 check_signatures itself, or prefix, or ...) from being overwritten by valu=
es in the grubenv file. =A0This seems like it would lead to an overly compl=
ex set of rules about what variables can or cannot be modified.</div>
<div><br></div><div>So, instead of storing name=3Dvalue pairs in an untrust=
ed file, what about just storing a single environment variable&#39;s value =
in a file? =A0This way, the environment variable name that is (possibly ove=
rwritten) written on load can be specified in the signed, verified config f=
ile (grub.cfg). =A0An arbitrarily malicious &#39;value&#39; in the file cou=
ld only impact the value of the environment variable of interest.</div>
<div><br></div><div>I further propose constraining both the name and value =
for such commands to a safe subset of allowable characters (since right now=
 some potentially dangerous characters are legal in the name of grub enviro=
nment variables -- think of bobby tables). =A0Perhaps [A-Za-z0-9_] (upper a=
nd lowercase letters, numbers, and underscore). =A0</div>
<div><br></div><div>This would result in the addition of two new commands:<=
/div><div><br></div><div>load_env_untrusted [VARIABLE_NAME] [PATH_TO_FILE]<=
/div><div>save_env_untrusted [VARIABLE_NAME] [PATH_TO_FILE]</div><div><br>
</div><div>load_env_untrusted would assign to the grub environment variable=
 VARIABLE_NAME the first 0 or more bytes of PATH_TO_FILE that comply with t=
he [A-Za-z0-9_] policy.</div><div><br></div><div>save_env_untrusted would w=
rite the first 0 or more bytes currently assigned to VARIABLE_NAME and that=
 comply with [A-Za-z0-9_] into the file PATH_TO_FILE, followed by a termina=
tor. =A0I propose using newline &#39;\n&#39; as terminator to keep the file=
 ASCII and human-readable.</div>
<div><br></div><div>These commands (load_env_untrusted, save_env_untrusted)=
 would be invoked from a signed, verified grub.cfg. =A0The name of the envi=
ronment variable that is modified or stored is controlled only by the signe=
d, verified grub.cfg.</div>
<div><br></div><div>I propose that the file that is read or written must al=
ready exist and must be exactly 1024 bytes in size, just like the existing =
grubenv. =A0This minor amount of wasted space (since I presume most legitim=
ate environment variable values will be significantly less than 1024 bytes,=
 e.g., a few bytes in the case of savedefault storing a small integer) is b=
asically harmless.</div>
<div><br></div><div>If these ideas are agreeable I will follow up with a pa=
tch that implements this functionality.</div><div><br></div><div>Thanks!</d=
iv><div>-Jon</div></div>

--001a11c30920e6fe8004e4dcd072--

