Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797018150;
	b=Knmf2lD+Dzl8D71VHLLSQrNEW0uyT5HKMTaiLDV1c4eoS96nCIc+v4aOkcTc5wZkiWzp
	 /bEektuOw3pprWmxZNnpQFf648AMSWnggwtsbmN3azjHsGqLoMEszrHTznp4Vb/Wk3vtA
	 PEdLzaIZyYxMxIWMMd2q0fDFi51f5Y76R8ySV6HLsJFlCEDC4PzV4QOB1ciZkQaXGzhqj
	 2Kq76xVCCyTMMCp56XaRqms5+x4o6IVdI6G1jwgYKjZyDmTmchuR+y4Ia6RMhr8ys/YxP
	 gijnWkLD76IrNhbnQt0mWUnFmVpJ6OJIpzC9MbHvX7C73jog7u0xUWyGEfMkzieBQ7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797018150;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=cA4SJFhrxV/RrPuyXLjudqRdXEZxTb3Et1xMGpiForo=;
	b=rG4x5Vmv2Rz7hn6X9uT0F3Mk6cTZILXPB3NKsVkpWBjJ7CXijp/br2SYhknqztYpPj3w
	 v6fORvRJyfijl8tL8dX5AORy1GOOrSn2CObchm44uckdDjkEfof+XIV80wgF/EJBT6Qir
	 b7Ff/m2LSB805uYLYWjrfJ0nX+EdB3rHJrpB6bohCojiepzMvOjVHRELdG3Qe/WplDAVj
	 WREeSksY7VAnpG5Su0HLDrQ/I2Myb6fZxLF+zaMjIudBs85VmUwClcGC438oquGb0McF0
	 OdjGLFFwNzGtbbK230O3ZChnpWh80cf4ShgFjlzf5rZ4AAs8YSN2HTh0DTJztO45Reg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U7JYB4xV;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7904606A692
	for <virtio-fs@lists.linux.dev>; Fri, 11 Dec 2026 19:42:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7904606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U7JYB4xV
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so10063315e9.1
        for <virtio-fs@lists.linux.dev>; Fri, 11 Dec 2026 11:42:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797018147; x=1797622947; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cA4SJFhrxV/RrPuyXLjudqRdXEZxTb3Et1xMGpiForo=;
        b=U7JYB4xVm41Vwj2228Gaxn+VNQZKCSgdYqggOunXGMfgsFm3oK0qv4jw5Pj85n5Nj6
         2ieZPtCBqmMsuMn0x1TJOXEp+nZO2diOElGdMG4jeg4Tmsa4uM9uHp+iU4N6FYkkVoe4
         6YAiOrirp0pJuo90LXzKezzAblQoYMCXkFOzPYIdKpHWfFTSOZBtgZn4f4sNtOk8xa80
         iA6MKMB8lKZzU1Li6ygDJB0vt9IEdg+6Oiy+5z6HtdBT45Y7IXsG2mQLZRWADoAlfFt4
         LGqIxtghxBmVnyPtb4V82MxE+MjLEgDfTqWy4On6VRX4JIGQbFhYqDNWFMz+aBrqtXpt
         FTlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797018147; x=1797622947;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cA4SJFhrxV/RrPuyXLjudqRdXEZxTb3Et1xMGpiForo=;
        b=FlmE2DGEw182RaZWLWLHqYs48YVnj0YKoS3ZV3rHd6c8fawyFweOPmx4BwR98H7x8r
         l+kuShrGEVQ+I+xNr81j8xNeuROMeN+utpsU7ZN/lFuAq7aZh6VhA2Kx4zfyQixxNDtm
         Hmig27boEahshfu5PIGZwPOP6Cj9WPz0ffm0SvK4X23qkY88/7oO+36LC2uXfpkU9E1C
         AlAPcSwCxaRgFud8BmRtWJntE79WcJv9W+lI0mmFmis67cKu9GJ8gita3a3PjeV+7YrZ
         2mGQpBJpvfvI9G2Jc/Cm2yZAxGoRl+56le3MDAdQp3Wcj5e7ZY90VJIi7bX4alupexYV
         zzVA==
X-Forwarded-Encrypted: i=1; AL+hErHonVI5WzxtbcfcElPqWZMv2sNvNu/VzpM/04o/CCpf7WGy/cct0n847r+lMyZ9gjXRWVrzT1YeuEE=@lists.linux.dev
X-Gm-Message-State: APuU4Z9HKx7GZQDDOUBcDjT1LULZZPov8xUPIJjLYijLt66ye+tNp/2e
	jSUbBDgfOYU0HHiNDv75qtw7JN5RKYnXfv7Kb4xJV8hvlZZYasDSZ25q
X-Gm-Gg: AZFdTZdLnNOpEqIl3rChuuEG0xDkrQw4ItS8f0RasPkRPCYf6uHYEonbD7KnTEWndV1
	bnhv4ij/MutSTVIDvrbXWeYMCWmKJu70kskcHTKkCZxicV/iLuN5R0U1wOhxhIHOWLBc8lfkk79
	P5AMNm3MAahmTIlGx1fpaq81tA+94hrIZt/SHHhbdFl3h6C7Q6GbGnJXyn0Le0GSHe7Q/kmeO0V
	Dq4Dp4NrMcLrkppWwAqKLHC5naWgfep2H6YeFp9ARJyfXYPRq2B7YQsImWegifjZhnUyq+DYPYs
	r/8ilFwLAK0dr7SlghQXjivKcP3XEH7z04gDUb1opd5HKfVswaxxWZAo+9L6AJAQLsVd6lf8VQo
	xrOcaWMVz8ayCjysNqpesrceu/n0vXo6KFcU5+DoVNuI89ynWJ8J+9AoSH7NVbBAkIbw6ZLUHYj
	2hnQLHnPmxQKxXx2gue94M6GCnEU0BsSTSA4UWW5V/N0pvn4ym5HR5bmWx3+ttqOVfcGlbRG/MC
	jG8LdVCyhaLhzSkVzElyohnMU/IJWzu57voXqvNHUX/ccMIPYTfbYFbXN0oWq+nCuIRyp9zidfc
	VSC6ttNSP7MNTyR060FRLbarfElCV60NyvGSZd+PClOtZXRjxiY8L0F5/KKzhuAlf1LE0T3M6Kd
	n+8NQJzlcQA+/Fp0JfPrVUvJtjDHstXErO59lLIoHGMKzS+fH+9p6ORTYYr5vwNKkPKyvu4I7G7
	lwWkOPJR140D1+350FNd4uYMjfoW/wTvdMUPsbATGjvbVWPN5Z0GG5p1qkOccQRhSjbw==
X-Received: by 2002:a05:600c:a5a6:b0:4bb:643e:3b8a with SMTP id 5b1f17b1804b1-4bc31993405mr6880395e9.17.1797018147256;
        Fri, 11 Dec 2026 11:42:27 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa (adijon-651-1-102-98.w86-204.abo.wanadoo.fr. [86.204.145.98])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b366csm7909878f8f.16.2026.12.11.11.42.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 11:42:26 -0800 (PST)
From: Lachlan MacKenzie <lachlanmackenzie1234@gmail.com>
Date: Fri, 11 Dec 2026 20:40:09 +0100
Subject: [RFC PATCH 3/3] Documentation: virtiofs: describe the connection
 inode watermark
X-Mailing-List: virtio-fs@lists.linux.dev
List-Id: <virtio-fs.lists.linux.dev>
List-Post: <mailto:virtio-fs@lists.linux.dev>
List-Help: <mailto:virtio-fs+help@lists.linux.dev>
List-Subscribe: <mailto:virtio-fs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtio-fs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtio-fs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-inode-budget-send-v1-3-9558180a3c8e@gmail.com>
References: <20261211-inode-budget-send-v1-0-9558180a3c8e@gmail.com>
In-Reply-To: <20261211-inode-budget-send-v1-0-9558180a3c8e@gmail.com>
To: Miklos Szeredi <miklos@szeredi.hu>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, 
 Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, 
 German Maglione <gmaglione@redhat.com>, Vivek Goyal <vgoyal@redhat.com>, 
 Stefan Hajnoczi <stefanha@redhat.com>, 
 =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: fuse-devel@lists.linux.dev, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, virtualization@lists.linux.dev, 
 linux-doc@vger.kernel.org, 
 Lachlan MacKenzie <lachlanmackenzie1234@gmail.com>, 
 virtio-fs@lists.linux.dev
X-Mailer: b4 0.16.0

Document the two device attributes, the budget range, and how the
first mount selects a value. Explain how subsequent mounts share the
connection and how the live setting interacts with objects in use.

Signed-off-by: Lachlan MacKenzie <lachlanmackenzie1234@gmail.com>
---
 Documentation/ABI/testing/sysfs-fs-virtiofs | 22 ++++++++++++++++++++++
 Documentation/filesystems/virtiofs.rst      | 27 +++++++++++++++++++++++++++
 2 files changed, 49 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-fs-virtiofs b/Documentation/ABI/testing/sysfs-fs-virtiofs
index 4839dbce997e..fbe51a2ed3bf 100644
--- a/Documentation/ABI/testing/sysfs-fs-virtiofs
+++ b/Documentation/ABI/testing/sysfs-fs-virtiofs
@@ -9,3 +9,25 @@ Date:		Feb 2024
 Contact:	virtio-fs@lists.linux.dev
 Description:
 		Symlink to the virtio device that exports this filesystem.
+
+What:		/sys/fs/virtiofs/<n>/inodes
+Date:		Dec 2026
+Contact:	virtio-fs@lists.linux.dev
+Description:
+		[RO] Number of live guest inode objects on the mounted
+		connection. Reads as 0 when the device is unmounted.
+
+What:		/sys/fs/virtiofs/<n>/inode_budget
+Date:		Dec 2026
+Contact:	virtio-fs@lists.linux.dev
+Description:
+		[RW] Soft reclaim watermark for the mounted connection, in
+		guest inode objects. The range is 0 through 4294967295. Zero
+		disables budget-triggered reclaim and is the default.
+
+		The first mount takes its inode_budget= option or the value of
+		the inode_budget module parameter. A write updates the shared
+		connection and queues reclaim if its inode count exceeds the
+		new nonzero value. Inodes in use can keep the count above the
+		watermark. Reads return 0 and writes fail with ENODEV when
+		the device is unmounted. See Documentation/filesystems/virtiofs.rst.
diff --git a/Documentation/filesystems/virtiofs.rst b/Documentation/filesystems/virtiofs.rst
index fd4d2484e949..e0bb752d327b 100644
--- a/Documentation/filesystems/virtiofs.rst
+++ b/Documentation/filesystems/virtiofs.rst
@@ -53,6 +53,33 @@ are ignored. The atime behavior for virtiofs is the same as the
 underlying filesystem of the directory that has been exported
 on the host.
 
+Inode budget
+~~~~~~~~~~~~
+
+A virtiofs server can retain host resources while the guest caches inodes.
+The guest can start reclaim even when guest memory is plentiful by choosing
+an inode watermark for the connection.
+
+The first mount can set the watermark with the ``inode_budget=<n>`` option.
+Otherwise it takes the current value of the ``inode_budget`` module parameter.
+Both accept unsigned 32-bit values. The default of zero disables this
+reclaim policy. For example::
+
+  mount -t virtiofs -o inode_budget=20000 myfs /mnt
+
+Allocation above a nonzero watermark schedules asynchronous reclaim of
+unused cache objects. A pass aims for one eighth below the watermark and
+backs off when the count stays high. Inodes in use remain live. A later
+lookup of a reclaimed inode can require another request to the server.
+
+Mounts that share a connection share this policy. A subsequent mount can
+omit the option or specify the connection's current value. An explicit
+conflicting value is rejected on a repeated mount or remount. To change
+the mounted connection, write
+the new value to ``/sys/fs/virtiofs/<n>/inode_budget``. The adjacent
+``inodes`` file reports the guest inode count with the policy enabled or
+disabled. The device's own resource use can be measured on the host.
+
 Internals
 =========
 Since the virtio-fs device uses the FUSE protocol for file system requests, the

-- 
2.48.1

