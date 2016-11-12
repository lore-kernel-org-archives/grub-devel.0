Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1c5c4O-0007gx-Bh
	for mharc-grub-devel@gnu.org; Sat, 12 Nov 2016 12:26:24 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33766)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <hufman@gmail.com>) id 1c5c4L-0007ZK-U9
	for grub-devel@gnu.org; Sat, 12 Nov 2016 12:26:23 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <hufman@gmail.com>) id 1c5c4K-0000Ck-Od
	for grub-devel@gnu.org; Sat, 12 Nov 2016 12:26:21 -0500
Received: from mail-oi0-x234.google.com ([2607:f8b0:4003:c06::234]:36823)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <hufman@gmail.com>) id 1c5c4K-0000C3-CK
	for grub-devel@gnu.org; Sat, 12 Nov 2016 12:26:20 -0500
Received: by mail-oi0-x234.google.com with SMTP id v84so18152187oie.3
	for <grub-devel@gnu.org>; Sat, 12 Nov 2016 09:26:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:from:date:message-id:subject:to;
	bh=UvzywsdrowrLYn5g8lxhKJNH8takLDWmiPidXXi8lFw=;
	b=AZsLTNYUGj2aezuEV/ue1wbu9irQP696IDi3+nLUswx98nSUKgsRU8Jm7m2iaUIt9C
	Z91epoEdgsJFCZNHURakN+jJmPk1warHCa3IOfbJvifQC4me0zLcZrpbU7ViP00XSGSH
	7leZiRys9NUIOW0K2FbHmI7ySnyTwmsIr10mCWzVYrd8c7W2W93zixOFGcPnUMyAJgVg
	+T6O3O2iInPq9Xmb4HAj9MKQ6Vip/Yv/ba8/CpEmYSBJaYBUzNyzWR5AdDi80VJ814mC
	P2y56YA+6LAoxQBunsLO+rAuH2dDJo+qmgHux6xykI1ARaUJhiyVFpkXB79i5dedHWqb
	uMYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
	bh=UvzywsdrowrLYn5g8lxhKJNH8takLDWmiPidXXi8lFw=;
	b=TVrHFq9LBiotFekdXPx2eHuI/R+84Rnv7LoxaRXacBYU4TM7hc4Q5o/C2LrqWKCVnq
	lUMRiNpupcbG48YceoT+bGMEW0sUv7O81Xznhh+z+Sddtad8xyg6C/G95B4/uYUtFvwX
	E9Y7zSkHvsjb8TNE5Ewk4bBc/VFhnm9dEu0g9yXNk1PaKHHvQBBDlWtSGJ2SrjNNiPT1
	9FSXXbAae8HSVrla/sPROJq3Swa3LQ16Abi5Y0hF2K08oLf/s3T6pjbrq0v8o3aLICUb
	J8oKE68pQyctILAUohstqtq3CQ20LOZVFPReaB/sApD8zIyr7mvyxo4L+bP3alN+MosC
	SU+w==
X-Gm-Message-State: ABUngve8Xkozczos/YFfS2+FCmFKrDKZKR/bpikdDGrgCjCoSZ2X09F/fDn/jav0awu5hnXxC07MMDywdE8PDw==
X-Received: by 10.202.187.10 with SMTP id l10mr2835434oif.191.1478971578216;
	Sat, 12 Nov 2016 09:26:18 -0800 (PST)
MIME-Version: 1.0
Received: by 10.157.29.146 with HTTP; Sat, 12 Nov 2016 09:26:17 -0800 (PST)
From: Walter Huf <hufman@gmail.com>
Date: Sat, 12 Nov 2016 09:26:17 -0800
Message-ID: <CAFfisSxz7=6+3_45198omJRRO58Sa2aXX-dwguZToLHfrMyEBQ@mail.gmail.com>
Subject: Patch: Improve HTTP time by sending Connection:close
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=001a113ce0408d782905411de70b
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4003:c06::234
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
X-List-Received-Date: Sat, 12 Nov 2016 17:26:23 -0000

--001a113ce0408d782905411de70b
Content-Type: text/plain; charset=UTF-8

GRUB's HTTP module declares support for HTTP/1.1, which defaults to
Connection:keepalive. At the end of the content, the server holds the TCP
connection open waiting for the next request.
It seems that grub_net_poll_cards() is watching for the HTTP module to set
net->stall, and otherwise waits the full 400ms GRUB_NET_INTERVAL to return
to processing. However, HTTP module only sets that flag in specific
conditions:

   - parse_line detects that we are at the end of downloading a chunked
   Transfer-Encoding
   - http_err detects a problem with the underlying TCP connection
   - http_receive has queued 20 netbuffer packets for processing

If the file is small and takes less than 20 packets, and the server is not
using chunked encoding, grub_net_poll_cards() will wait the full 400ms
before continuing to process and finish the file download.

This patch sets Connection:close, which will tell the server to close the
connection as soon as it has finished sending the file. GRUB closes any
connections that are left open (in http_seek), so it does not change
performance. When the server disconnects, I think it triggers http_err and
then quits out of grub_net_poll_cards early.

---
diff --git a/grub-core/net/http.c b/grub-core/net/http.c
index 5aa4ad3..a5d64f6 100644
--- a/grub-core/net/http.c
+++ b/grub-core/net/http.c
@@ -318,6 +318,7 @@ http_establish (struct grub_file *file, grub_off_t
offset, int initial)
    + grub_strlen (data->filename)
    + sizeof (" HTTP/1.1\r\nHost: ") - 1
    + grub_strlen (file->device->net->server)
+   + sizeof ("\r\nConnection: close") - 1
    + sizeof ("\r\nUser-Agent: " PACKAGE_STRING
      "\r\n") - 1
    + sizeof ("Range: bytes=XXXXXXXXXXXXXXXXXXXX"
@@ -366,6 +367,17 @@ http_establish (struct grub_file *file, grub_off_t
offset, int initial)
        grub_strlen (file->device->net->server));

   ptr = nb->tail;
+  err = grub_netbuff_put (nb,
+  sizeof ("\r\nConnection: close")
+  - 1);
+  if (err)
+    {
+      grub_netbuff_free (nb);
+      return err;
+    }
+  grub_memcpy (ptr, "\r\nConnection: close",
+       sizeof ("\r\nConnection: close") - 1);
+  ptr = nb->tail;
   err = grub_netbuff_put (nb,
   sizeof ("\r\nUser-Agent: " PACKAGE_STRING "\r\n")
   - 1);

--001a113ce0408d782905411de70b
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">GRUB&#39;s HTTP module declares support for HTTP/1.1, whic=
h defaults to Connection:keepalive. At the end of the content, the server h=
olds the TCP connection open waiting for the next request.<br><div>It seems=
 that=C2=A0grub_net_poll_cards() is watching for the HTTP module to set net=
-&gt;stall, and otherwise waits the full 400ms GRUB_NET_INTERVAL to return =
to processing. However, HTTP module only sets that flag in specific conditi=
ons:</div><div><ul><li>parse_line detects that we are at the end of downloa=
ding a chunked Transfer-Encoding</li><li>http_err detects a problem with th=
e underlying TCP connection</li><li>http_receive has queued 20 netbuffer pa=
ckets for processing</li></ul><div>If the file is small and takes less than=
 20 packets, and the server is not using chunked encoding, grub_net_poll_ca=
rds() will wait the full 400ms before continuing to process and finish the =
file download.</div></div><div><br></div><div>This patch sets Connection:cl=
ose, which will tell the server to close the connection as soon as it has f=
inished sending the file. GRUB closes any connections that are left open (i=
n http_seek), so it does not change performance. When the server disconnect=
s, I think it triggers http_err and then quits out of grub_net_poll_cards e=
arly.</div><div><br></div><div>---</div><div><div>diff --git a/grub-core/ne=
t/http.c b/grub-core/net/http.c</div><div>index 5aa4ad3..a5d64f6 100644</di=
v><div>--- a/grub-core/net/http.c</div><div>+++ b/grub-core/net/http.c</div=
><div>@@ -318,6 +318,7 @@ http_establish (struct grub_file *file, grub_off_=
t offset, int initial)</div><div>=C2=A0<span class=3D"gmail-Apple-tab-span"=
 style=3D"white-space:pre">			</span> =C2=A0 + grub_strlen (data-&gt;filena=
me)</div><div>=C2=A0<span class=3D"gmail-Apple-tab-span" style=3D"white-spa=
ce:pre">			</span> =C2=A0 + sizeof (&quot; HTTP/1.1\r\nHost: &quot;) - 1</d=
iv><div>=C2=A0<span class=3D"gmail-Apple-tab-span" style=3D"white-space:pre=
">			</span> =C2=A0 + grub_strlen (file-&gt;device-&gt;net-&gt;server)</div=
><div>+<span class=3D"gmail-Apple-tab-span" style=3D"white-space:pre">			</=
span> =C2=A0 + sizeof (&quot;\r\nConnection: close&quot;) - 1</div><div>=C2=
=A0<span class=3D"gmail-Apple-tab-span" style=3D"white-space:pre">			</span=
> =C2=A0 + sizeof (&quot;\r\nUser-Agent: &quot; PACKAGE_STRING</div><div>=
=C2=A0<span class=3D"gmail-Apple-tab-span" style=3D"white-space:pre">				</=
span> =C2=A0 =C2=A0 &quot;\r\n&quot;) - 1</div><div>=C2=A0<span class=3D"gm=
ail-Apple-tab-span" style=3D"white-space:pre">			</span> =C2=A0 + sizeof (&=
quot;Range: bytes=3DXXXXXXXXXXXXXXXXXXXX&quot;</div><div>@@ -366,6 +367,17 =
@@ http_establish (struct grub_file *file, grub_off_t offset, int initial)<=
/div><div>=C2=A0<span class=3D"gmail-Apple-tab-span" style=3D"white-space:p=
re">	</span> =C2=A0 =C2=A0 =C2=A0 grub_strlen (file-&gt;device-&gt;net-&gt;=
server));</div><div>=C2=A0</div><div>=C2=A0 =C2=A0ptr =3D nb-&gt;tail;</div=
><div>+ =C2=A0err =3D grub_netbuff_put (nb,</div><div>+<span class=3D"gmail=
-Apple-tab-span" style=3D"white-space:pre">			</span> =C2=A0sizeof (&quot;\=
r\nConnection: close&quot;)</div><div>+<span class=3D"gmail-Apple-tab-span"=
 style=3D"white-space:pre">			</span> =C2=A0- 1);</div><div>+ =C2=A0if (err=
)</div><div>+ =C2=A0 =C2=A0{</div><div>+ =C2=A0 =C2=A0 =C2=A0grub_netbuff_f=
ree (nb);</div><div>+ =C2=A0 =C2=A0 =C2=A0return err;</div><div>+ =C2=A0 =
=C2=A0}</div><div>+ =C2=A0grub_memcpy (ptr, &quot;\r\nConnection: close&quo=
t;,</div><div>+<span class=3D"gmail-Apple-tab-span" style=3D"white-space:pr=
e">	</span> =C2=A0 =C2=A0 =C2=A0 sizeof (&quot;\r\nConnection: close&quot;)=
 - 1);</div><div>+ =C2=A0ptr =3D nb-&gt;tail;</div><div>=C2=A0 =C2=A0err =
=3D grub_netbuff_put (nb,=C2=A0</div><div>=C2=A0<span class=3D"gmail-Apple-=
tab-span" style=3D"white-space:pre">			</span> =C2=A0sizeof (&quot;\r\nUser=
-Agent: &quot; PACKAGE_STRING &quot;\r\n&quot;)</div><div>=C2=A0<span class=
=3D"gmail-Apple-tab-span" style=3D"white-space:pre">			</span> =C2=A0- 1);<=
/div></div><div><br></div></div>

--001a113ce0408d782905411de70b--

